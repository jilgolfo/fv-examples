"""Recompile all published property proofs of one refund circuit and print their kernel axioms."""
import argparse
import os
from pathlib import Path
import re
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[5]
sys.path.insert(0, str(ROOT / "helper/global"))
from replay_translation import RECORD, RUN, output, run

project = ROOT / "noir-projects"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("entry", choices=RECORD["entry_points"])
    parser.add_argument("--acir-lean", required=True, type=Path)
    args = parser.parse_args()
    tool = args.acir_lean.resolve()
    if output("git", "-C", tool, "rev-parse", "HEAD").decode().strip() != RECORD["acir_lean_commit"]:
        raise ValueError("unexpected tool revision")
    run("git", "-C", tool, "diff", "--quiet", "HEAD", "--")
    run("lake", "build", "AcirLib.Gadgets.Bool", "AcirLib.Gadgets.IsZero", "AcirLib.Gadgets.Radix",
        "AcirLib.Gadgets.Swap", "AcirLib.Gadgets.Compare", "AcirLib.Gadgets.TruncField", "AcirLib.Gadgets.Overflow", "AcirLib.Opcode", "AcirLib.Linear", cwd=tool)
    files = sorted((project / args.entry / "proofs").glob("property_*/theorem_*.lean"),
                   key=lambda f: int(f.stem.split("_")[1]))
    if not files:
        raise ValueError("missing property theorems")
    scratch = RUN / "scratch"
    scratch.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=scratch, prefix=args.entry + "-properties-") as tmp:
        dst = Path(tmp)
        # Reuse the certified dependency closure and rebuild every property and local helper.
        (dst / args.entry / "proofs").mkdir(parents=True)
        for relative in ("transpile_acir_lean", "proofs/satisfiability"):
            source = RUN / "build/modules" / args.entry / relative
            if not source.is_dir():
                raise FileNotFoundError(f"replay the translation and satisfiability first: {source}")
            (dst / args.entry / relative).symlink_to(source, target_is_directory=True)
        libraries = [dst, tool / ".lake/build/lib/lean"]
        env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, libraries)))
        compiled = set()

        def compile_proof(module):
            if module in compiled:
                return
            relative = Path(*module.split("."))
            source = (project / relative).with_suffix(".lean")
            for dep in re.findall(r"^import ([\w.]+)$", source.read_text(), re.M):
                if dep.startswith("shared_proof_support.") or ".proofs.property_" in dep:
                    compile_proof(dep)
            dest = (dst / relative).with_suffix(".olean")
            dest.parent.mkdir(parents=True, exist_ok=True)
            run("lean", "-R", project, "-o", dest, source, cwd=tool, env=env)
            compiled.add(module)

        modules = [".".join(f.relative_to(project).with_suffix("").parts) for f in files]
        for module in modules:
            compile_proof(module)
        declarations = [args.entry + ".properties." + name for f in files for name in
                        re.findall(r"^theorem (\w+)", f.read_text(), re.M)]
        query = dst / "AxiomCheck.lean"
        query.write_text("".join(f"import {m}\n" for m in modules) +
                         "".join(f"#print axioms {n}\n" for n in declarations))
        evidence = output("lean", query, cwd=tool, env=env).decode()
        print(evidence, end="")
        if "sorryAx" in evidence or any(f"'{decl}'" not in evidence for decl in declarations):
            raise ValueError("incomplete or admitted kernel proof")


if __name__ == "__main__":
    main()
