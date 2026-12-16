"""Recreate the reviewed Nargo workspace from source and annotated patches."""
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
from threading import Lock

ROOT = Path(__file__).resolve().parents[3]
RECORD = json.loads((ROOT / "build-parameters.json").read_bytes())
VERSION = RECORD["selected"]
PINS = RECORD["versions"][VERSION]
DATA = ROOT / ".agent" / VERSION
STAGE = DATA / "work/transpile"
_workspace = Lock()

def run(*args, **kwargs):
    return subprocess.run(list(map(str, args)), check=True, **kwargs)


def output(*args, **kwargs):
    return run(*args, capture_output=True, text=True, **kwargs).stdout.strip()


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def require(condition, reason):
    if not condition:
        raise SystemExit(reason)


def check(path, expected):
    require(sha(path) == expected, f"SHA-256 mismatch for {path}")


def provision(name, pin):
    cache = DATA / "cache" / name
    if not (cache / ".git").exists():
        run("git", "init", "-q", cache)
    commit = pin["commit"]
    if subprocess.run(["git", "-C", cache, "cat-file", "-e", commit + "^{commit}"],
                      capture_output=True).returncode:
        run("git", "-C", cache, "fetch", "--depth=1", pin["repository"], commit)
    return cache


def prepare():
    for d in ["artifacts", "work", "scratch", "tmp", "build", "cache", "logs", "state", "runs"]:
        (DATA / d).mkdir(parents=True, exist_ok=True)
    os.environ["TMPDIR"] = str(DATA / "tmp")
    nargo = PINS["toolchain"]["nargo"]
    versions = output("nargo", "--version")
    require("noirc version = " + nargo["version"] + "+" + nargo["commit"] in versions
            and "is dirty: false" in versions, "Wrong Nargo build")
    for path, digest in PINS["source_sha256"].items():
        check(ROOT / path, digest)
        (STAGE / path).parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(ROOT / path, STAGE / path)
    for entry in PINS["entries"].values():
        for path, patch in entry["patches"].items():
            diff, copy = ROOT / patch["diff"], ROOT / patch["copy"]
            check(diff, patch["diff_sha256"])
            check(copy, patch["patched_sha256"])
            dest = STAGE / entry["package"] / path
            run("patch", "--batch", "--fuzz=0", "-s", "-o", dest,
                ROOT / entry["package"] / path, diff)
            check(dest, patch["patched_sha256"])
    dep = PINS["dependencies"]["poseidon"]
    repo = provision("poseidon", dep)
    tree = dep["commit"] + "^{tree}"
    require(output("git", "-C", repo, "rev-parse", tree) == dep["tree"], "Wrong Poseidon tree")
    target = STAGE / dep["staged_path"]
    target.mkdir(parents=True, exist_ok=True)
    for name in output("git", "-C", repo, "ls-tree", "-r", "--name-only",
                       tree, "Nargo.toml", "src").splitlines():
        (target / name).parent.mkdir(parents=True, exist_ok=True)
        (target / name).write_bytes(run("git", "-C", repo, "show", dep["commit"] + ":" + name,
                                       capture_output=True).stdout)


def nargo(*args):
    # Nargo chooses the outermost ancestor manifest. Use an isolated view of the
    # staged tree so the pristine repository workspace cannot override the patches.
    with _workspace, tempfile.TemporaryDirectory(prefix="rln-view-", dir="/tmp") as view:
        for name in ["Nargo.toml", "crates", "external"]:
            (Path(view) / name).symlink_to(STAGE / name)
        run("nargo", "--target-dir", STAGE / "target", *args, cwd=view)
