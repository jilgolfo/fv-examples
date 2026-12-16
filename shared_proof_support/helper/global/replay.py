#!/usr/bin/env python3
"""Regenerate the Noir artifacts and check their Lean certificates and proofs."""
import argparse
import ast
import gzip
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import tempfile

import stage
from stage import DATA, ROOT, PINS, check, output, provision, require, run, sha


def digest(obj):
    return hashlib.sha256(json.dumps(obj, sort_keys=True).encode()).hexdigest()


def setup():
    os.chdir(ROOT)
    stage.prepare()
    tc = PINS["toolchain"]
    pin = tc["transpiler"]
    if os.getenv("ACIR_LEAN"):
        tool = Path(os.environ["ACIR_LEAN"]).resolve()
    else:
        tool = provision("acir-lean", pin)
        run("git", "-C", tool, "checkout", "-q", "--detach", pin["commit"])
    require(output("git", "-C", tool, "rev-parse", "HEAD") == pin["commit"], "Wrong acir-lean revision")
    require(not output("git", "-C", tool, "status", "--porcelain"), "Modified acir-lean source tree")
    check(tool / "trusted.lock", pin["trusted_lock_sha256"])
    require((ROOT / "lean-toolchain").read_bytes() == (tool / "lean-toolchain").read_bytes(),
            "Wrong lean-toolchain")
    require(tc["lean"]["commit"] in output("lean", "--version"), "Wrong Lean commit")
    for key in ["LEAN_PATH", "LEAN", "LEAN_SYSROOT", "LEAN_PATH_EXTRA"]:
        os.environ.pop(key, None)
    os.environ.setdefault("ACIR_SANDBOX", tc["sandbox"])
    run(tool / "tool/scripts/trusted.sh")
    run("lake", "build", cwd=tool)
    return tool


def source(mod):
    return Path(*mod.split(".")).with_suffix(".lean")


def compare_poseidon():
    """Compare every coefficient and row boundary with the pinned Noir tables."""
    src = stage.STAGE / PINS["dependencies"]["poseidon"]["staged_path"]
    text = (src / "src/poseidon/bn254/consts.nr").read_text()
    require(re.search(r"fn alpha\(\) -> Field \{\s*5\s*\}", text), "Unexpected S-box power")
    tables = source("shared_proof_support.poseidon.Parameters").read_text()
    for width, partial in [(2, 56), (3, 57), (4, 56)]:
        body = text.split(f"pub fn x5_{width}_config()")[1].split("config(")[1].split("\n}")[0]
        t, f, r, a, constants, dense, pre, sparse = ast.literal_eval(
            "(" + body.replace("alpha()", "5"))
        row = 2 * t - 1
        require((t, f, r, a) == (width, 8, partial, 5) and len(constants) == t*f + r
                and len(sparse) == row*r, "Unexpected Poseidon shape")
        grouped = [sparse[i:i+row] for i in range(0, len(sparse), row)]
        lean = tables.split(f"def width{width} : Params where\n")[1].split("\n\n")[0]
        got = [ast.literal_eval(x) for x in re.split(
            r"^  (?:width|constants|dense|pre|sparse) := ", lean, flags=re.M)[1:]]
        require(got == [width, constants, dense, pre, grouped], "Poseidon parameters changed")


class Check:
    def __init__(self, tool, clean):
        self.tool = tool
        self.binary = tool / ".lake/build/bin/acir-lean"
        self.scripts = tool / "tool/scripts"
        self.path = (Path(tempfile.mkdtemp(dir=DATA / "runs", prefix="clean-"))
                     if clean else DATA / "build")
        self.lib = self.path / "lean"
        self.lib.mkdir(parents=True, exist_ok=True)
        self.receipts = self.path / "receipts"
        self.receipts.mkdir(exist_ok=True)
        os.environ["LEAN_PATH"] = os.pathsep.join(map(str, [self.lib, tool / ".lake/build/lib/lean"]))
        self.keys = {}
        self.rebuilt, self.reused = [], []
        self.checked = {}
        self.toolkey = digest([PINS["toolchain"], sha(self.binary), os.environ["ACIR_SANDBOX"]])

    def build(self, mod):
        if mod in self.keys:
            return self.keys[mod]
        path = source(mod)
        imports = re.findall(r"^import\s+([\w.]+)", path.read_text(), re.M)
        deps = [self.build(m) for m in imports if source(m).is_file()]
        key = digest([self.toolkey, mod, sha(path), deps])
        obj = self.lib / path.with_suffix(".olean")
        stamp = self.receipts / (mod + ".json")
        if obj.is_file() and stamp.exists() and json.loads(stamp.read_bytes()) == [key, sha(obj)]:
            self.reused.append(mod)
        else:
            print("Compile", mod, flush=True)
            obj.parent.mkdir(parents=True, exist_ok=True)
            run("lean", "-o", obj, path)
            stamp.write_text(json.dumps([key, sha(obj)]))
            self.rebuilt.append(mod)
        self.keys[mod] = key
        return key

    def translate(self, name):
        e = PINS["entries"][name]
        a = e["artifact"]
        for path, want in a["files"].items():
            check(path, want)
        check(a["source_abi"], a["abi_sha256"])
        data = self.path / "generated" / name
        data.mkdir(parents=True, exist_ok=True)
        artifact = stage.STAGE / "target" / (name + ".json")
        inner = data / "inner.bin"
        # Include every staged input, including manifests and the patch copies.
        key = digest([self.toolkey, PINS["source_sha256"], PINS["dependencies"], e["patches"],
                      e["parameters"], e["overrides"], a["inner_sha256"], a["files"], a["abi_sha256"],
                      a["public_layout"], a["census"], a["import_args"]])
        receipt = self.receipts / (name + "-artifact.json")
        if (receipt.is_file() and artifact.is_file() and inner.is_file()
                and sha(inner) == a["inner_sha256"]
                and json.loads(receipt.read_bytes()) == [key, sha(artifact)]):
            print("Reuse checked certificate for", name, flush=True)
        else:
            print("Regenerate", name, flush=True)
            stage.nargo("compile", "--package", name, "--force")
            require(json.loads(artifact.read_bytes())["abi"] == json.loads(Path(a["source_abi"]).read_bytes()),
                    "ABI changed")
            run(self.scripts / "extract-inner.sh", artifact, inner)
            check(inner, a["inner_sha256"])
            census = output(self.binary, "census", inner).splitlines()
            require(dict(x.split() for x in census) == {k: str(v) for k, v in a["census"].items()},
                    "ACIR census changed")
            require(output(self.binary, "names", "--layout", artifact).splitlines() == a["public_layout"],
                    "ABI layout changed")
            cert = data / "Cert.lean"
            cmd = output(self.binary, "import", inner, a["cert_module"], cert, *a["import_args"])
            parts = []
            for line in cmd.splitlines():
                tag, module, f = line.split(maxsplit=2)
                require(tag == "part", "Invalid split output")
                check(f, sha(source(module)))
                parts.append(module + ":" + f)
            check(cert, sha(source(a["cert_module"])))
            run(self.scripts / "verify-certificate.sh", artifact, cert, a["cert_module"], *parts)
            receipt.write_text(json.dumps([key, sha(artifact)]))
        self.build(a["abi_module"])
        self.inventory(a["abi_module"], a["kernel"])
        return inner

    def witness(self, name, inner, rec):
        e = PINS["entries"][name]
        a = e["artifact"]
        module = rec["module"]
        check(rec["input"], rec["input_sha256"])
        check(source(module), rec["source_sha256"])
        data = inner.parent / module
        data.mkdir(exist_ok=True)
        filename = rec.get("binary_name", "witness.bin")
        require(re.fullmatch(r"(?:witness|case_[0-9]+)\.bin", filename), "Invalid witness name")
        assignment = data / filename
        generated = data / "Witness.lean"
        stamp = self.receipts / (module + "-candidate.json")
        key = digest([self.toolkey, a["inner_sha256"], rec])
        if (stamp.exists() and json.loads(stamp.read_bytes()) == key
                and assignment.exists() and sha(assignment) == rec["witness_sha256"]
                and generated.exists() and sha(generated) == rec["source_sha256"]):
            print("Reuse witness for", module, flush=True)
        else:
            shutil.copyfile(rec["input"], stage.STAGE / e["package"] / "Prover.toml")
            stage.nargo("execute", "--package", name, name)
            target = stage.STAGE / "target"
            run(self.scripts / "extract-inner.sh", target / (name + ".json"), data / "executed.bin")
            check(data / "executed.bin", a["inner_sha256"])
            assignment.write_bytes(gzip.decompress((target / (name + ".gz")).read_bytes()))
            check(assignment, rec["witness_sha256"])
            run(self.binary, "check", inner, assignment)
            run(self.binary, "witness", inner, assignment, a["cert_module"], module, generated)
            check(generated, rec["source_sha256"])
            stamp.write_text(json.dumps(key))
        self.build(module)

    def proof(self, name, inner, proof):
        for rec in proof.get("witnesses", []):
            self.witness(name, inner, rec)
        self.build(proof["module"])
        self.inventory(proof["module"], proof["kernel"])

    def property(self, name, inner, row, rec):
        require(rec.get("module") and rec["status"] != "pending",
                f"No checked result for {name} {row}")
        folder = Path(PINS["entries"][name]["package"]) / "proofs" / ("property_" + str(rec["file_id"]))
        require(source(rec["module"]) == Path(rec["theorem"]) == folder / f"theorem_{rec['file_id']}.lean"
                and Path(rec["trust"]) == folder / "TRUSTBOUNDARY.md" and Path(rec["trust"]).is_file()
                and rec["declaration"] in rec["kernel"], f"Wrong proof target for {name} {row}")
        print(f"Checking {name} {row} ({rec['status']})", flush=True)
        self.proof(name, inner, rec)

    def inventory(self, mod, expected):
        for decl in expected:
            require(re.fullmatch(r"[a-zA-Z0-9_'.]+", decl), "Malformed declaration name")
        names = ", ".join("``" + d for d in expected)
        query = self.path / ("CheckDependencies_" + mod.replace(".", "_") + ".lean")
        query.write_text(f"""import Lean
import {mod}
open Lean Elab Command
run_cmd do
  for n in [{names}] do
    let ax ← collectAxioms n
    logInfo m!"CHECKED {{n}} | {{ax}}"
""")
        results = {}
        for msg in output("lean", query).splitlines():
            if msg.startswith("CHECKED "):
                n, axes = msg[8:].split(" | ")
                results[n] = re.findall(r"[^, \[\]]+", axes)
                require(set(results[n]) <= {"propext", "Quot.sound", "Classical.choice"},
                        "Unexpected axiom in " + n)
        require(results == expected, "Kernel dependency inventory changed in " + mod)
        self.checked.update(results)

    def finish(self):
        report = {"rebuilt": self.rebuilt, "reused": self.reused, "checked": self.checked}
        (self.path / "checked.json").write_text(json.dumps(report, indent=2) + "\n")
        print(f"PASS: {len(self.checked)} declarations checked, {len(self.rebuilt)} modules built, "
              f"{len(self.reused)} modules reused. Results in {self.path.relative_to(ROOT)}/checked.json")


def clean_all(check_run):
    """Build the common imports once, then check the two disjoint module trees."""
    from concurrent.futures import ThreadPoolExecutor, as_completed
    from threading import Event

    check_run.build("shared_proof_support.Construction")
    check_run.build("shared_proof_support.poseidon.Instances")
    stopped = Event()

    def suite(name):
        try:
            inner = check_run.translate(name)
            if not stopped.is_set():
                check_run.proof(name, inner, PINS["entries"][name]["satisfiability"])
            for key, rec in PINS["properties"][name].items():
                if stopped.is_set():
                    return
                check_run.property(name, inner, key, rec)
        except BaseException:
            stopped.set()
            raise

    with ThreadPoolExecutor(max_workers=2) as pool:
        jobs = [pool.submit(suite, name) for name in PINS["entries"]]
        for job in as_completed(jobs):
            job.result()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--entry", choices=list(PINS["entries"]))
    parser.add_argument("--target", default="all",
                        help="all, translation, satisfiability, poseidon, a row ID or property_<number>")
    parser.add_argument("--clean", action="store_true", help="use a new empty module and receipt directory")
    args = parser.parse_args()
    single = args.target not in ("translation", "satisfiability", "poseidon", "all")
    if single and not args.entry:
        parser.error("Choose --entry for a single property")
    check_run = Check(setup(), args.clean)
    if args.target in ("all", "poseidon") or single:
        compare_poseidon()
        ref = PINS["poseidon_reference"]
        check_run.build(ref["module"])
        check_run.inventory(ref["module"], ref["kernel"])
    if args.target == "poseidon":
        check_run.finish()
        return
    if args.clean and args.target == "all" and not args.entry:
        clean_all(check_run)
        check_run.finish()
        return
    for name in [args.entry] if args.entry else PINS["entries"]:
        rows = PINS["properties"][name]
        selected = [(key, r) for key, r in rows.items()
                    if args.target in ("all", key, "property_" + str(r["file_id"]))]
        if single and len(selected) != 1:
            parser.error(f"No unique {args.target} in {name}")
        inner = check_run.translate(name)
        if args.target in ("all", "satisfiability"):
            check_run.proof(name, inner, PINS["entries"][name]["satisfiability"])
        for key, rec in selected:
            check_run.property(name, inner, key, rec)
    check_run.finish()


if __name__ == "__main__":
    main()
