"""Compile one accepted assignment and its public satisfiability theorem after translation replay."""
import argparse
import sys
from pathlib import Path

root = Path(__file__).resolve().parents[5]
sys.path.insert(0, str(root / "helper/global"))
from replay_translation import RECORD, RUN, compile_modules, output, run

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("entry", choices=RECORD["entry_points"])
parser.add_argument("--acir-lean", type=Path, required=True)
args = parser.parse_args()
tool = args.acir_lean.resolve()
if output("git", "-C", tool, "rev-parse", "HEAD").decode().strip() != RECORD["acir_lean_commit"]:
    raise ValueError("unexpected tool revision")

run("git", "-C", tool, "diff", "--quiet", "HEAD", "--")
run("lake", "build", "AcirLib.Witness", cwd=tool)
namespace = args.entry + ".proofs.satisfiability"
modules = [namespace + "." + name for name in ("Relation", "Witness", "theorem", "Example")]
_, env = compile_modules(tool, args.entry, modules)
query = RUN / "scratch" / (args.entry + "_satisfiability_axioms.lean")
query.parent.mkdir(parents=True, exist_ok=True)
query.write_text(f"import {namespace}.theorem\nimport {namespace}.Example\n"
                 f"#print axioms {namespace}.satisfiable\n#print axioms {namespace}.example_profile\n")
run("lean", query, cwd=tool, env=env)
