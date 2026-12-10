"""Generate and check one translation from the pinned Oxide and acir-lean checkouts."""
import argparse
import hashlib
import io
import json
import os
from pathlib import Path
import subprocess
import tarfile

ROOT = Path(__file__).resolve().parents[2]
RUN = ROOT / ".agent/v001"
RECORD = json.loads((ROOT / "build-parameters.json").read_text())


def run(*args, **kwargs):
    return subprocess.run(args, check=True, **kwargs)


def output(*args, **kwargs):
    return run(*args, stdout=subprocess.PIPE, **kwargs).stdout


def compile_modules(tool, pkg, modules):
    """Compile the supplied modules in dependency order, preserving their Lean names."""
    project = ROOT / "noir-projects"
    lib = RUN / "build/modules"
    ns = pkg + ".transpile_acir_lean"
    env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, [lib, tool / ".lake/build/lib/lean"])))
    for module in modules:
        path = Path(*module.split("."))
        src = (project / path).with_suffix(".lean")
        dst = (lib / path).with_suffix(".olean")
        dst.parent.mkdir(parents=True, exist_ok=True)
        run("lean", "-R", project, "-o", dst, src, cwd=tool, env=env)
    return ns, env


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("entry", choices=RECORD["entry_points"])
    parser.add_argument("--oxide", type=Path, required=True, help="Oxide checkout containing the pinned commit")
    parser.add_argument("--acir-lean", type=Path, required=True, help="clean acir-lean checkout at the pinned revision")
    args = parser.parse_args()
    tool = args.acir_lean.resolve()
    pkg = args.entry
    ns = pkg + ".transpile_acir_lean"
    if output("git", "-C", tool, "rev-parse", "HEAD").decode().strip() != RECORD["acir_lean_commit"]:
        raise ValueError("acir-lean revision differs from the build record")
    run("git", "-C", tool, "diff", "--quiet", "HEAD", "--")
    run("lake", "build", "acir-lean", cwd=tool)

    work = RUN / "work/replay" / pkg
    work.mkdir(parents=True, exist_ok=True)
    artifact = work / (pkg + ".json")
    inner = artifact.with_suffix(".bin")
    pins = RECORD["shipped_artifacts"]
    artifact_path = pkg + "/" + artifact.name
    blob = output("git", "-C", args.oxide.resolve(), "show", RECORD["commit"] + ":" + pins["archive_at_source"])
    with tarfile.open(fileobj=io.BytesIO(blob)) as archive:
        data = archive.extractfile("./" + artifact_path).read()
    manifest = json.loads((ROOT / pins["manifest"]).read_text())
    if hashlib.sha256(data).hexdigest() != manifest[artifact_path]["sha256"]:
        raise ValueError("artifact SHA-256 differs from Oxide's manifest")
    artifact.write_bytes(data)
    run(tool / "scripts/extract-inner.sh", artifact, inner, cwd=tool)
    program = tool / ".lake/build/bin/acir-lean"
    run(program, "census", inner)
    parts = output(program, "import", inner, ns + ".Cert", work / "Cert.lean", "--split").decode().splitlines()
    run(program, "names", artifact, ns, work / "Names.lean")
    leaf = ROOT / "noir-projects" / pkg / "transpile_acir_lean"
    files = [Path("Cert.lean"), Path("Names.lean")]
    extra_args = []
    modules = []
    for line in parts:
        tag, module, filename = line.split(" ", 2)
        assert tag == "part"
        part = Path(filename).relative_to(work)
        files.append(part)
        extra_args.append(module + ":" + str(leaf / part))
        modules.append(module)
    for file in files:
        if (work / file).read_bytes() != (leaf / file).read_bytes():
            raise ValueError(f"generated translation differs from tracked file {file}")
    run(tool / "scripts/verify-certificate.sh", artifact, leaf / "Cert.lean", ns + ".Cert", *extra_args, cwd=tool)
    compile_modules(tool, pkg, modules + [ns + ".Cert", ns + ".Names", ns + ".ABI"])


if __name__ == "__main__":
    main()
