"""Reproduce the Order band agent review from a repository root."""
from pathlib import Path
import json, os, shutil, subprocess, sys, tempfile

def run(*cmd, **kwargs):
    subprocess.run(cmd, check=True, **kwargs)

def output(*cmd):
    return subprocess.check_output(cmd, text=True).strip()

def require(ok, message):
    if not ok:
        raise SystemExit(message)

data = json.loads(Path("build-parameters.json").read_text())
build = data["versions"][data["selected"]]
entries = build["entries"]
args = sys.argv[1:]
require(args in [["clean"], ["translate"]] or
        (len(args)==3 and args[0]=="check" and args[1] in entries and
         args[2] in ["sat", *build.get("properties",{}).get(args[1],{})]),
        "Use translate, clean, or check ENTRY sat|ROW")
selected = [args[1]] if args[0]=="check" else list(entries)
root = Path.cwd()
local = root/".agent"/data["selected"]
for part in "work/transpile scratch build tmp cache logs state runs artifacts".split():
    (local/part).mkdir(parents=True, exist_ok=True)
tool = local/"cache/lampe"
pin = build["lampe"]
os.environ.setdefault("LEAN_NUM_THREADS","6")
os.environ["CARGO_PROFILE_DEV_DEBUG"]="0"
os.environ["CARGO_NET_GIT_FETCH_WITH_CLI"]="true"
if not tool.exists():
    run("git","init","-q",tool)
    run("git","-C",tool,"fetch","--depth=1",pin["url"],pin["rev"])
    run("git","-C",tool,"checkout","-q","--detach","FETCH_HEAD")
require(output("git","-C",tool,"rev-parse","HEAD")==pin["rev"] and
        not output("git","-C",tool,"status","--porcelain","--untracked-files=no"), "Check Lampe pin or changes")
require("4.29.1" in output("lean","--version"),"Select Lean 4.29.1")
run("cargo","+1.90.0","build","--locked","--bin","lampe",cwd=tool)
if args==["clean"] and Path(".lake/build").exists():
    backup = Path(tempfile.mkdtemp(dir=local/"build"))
    Path(".lake/build").rename(backup/"previous")
for entry in selected:
    pkg = Path(entries[entry]["package"])
    with tempfile.TemporaryDirectory(dir=local/"work/transpile") as d:
        work = Path(d)
        for f in ["src/main.nr","Nargo.toml"]:
            (work/f).parent.mkdir(exist_ok=True)
            shutil.copyfile(pkg/f,work/f)
        (work/"out").mkdir()
        (work/"home").mkdir()
        run(tool/"target/debug/lampe","--root",work,"--target",work/"out",
            env=dict(os.environ, HOME=str(work/"home")))
        raw = work/"out/lampe"
        cfg = raw/"lakefile.toml"
        cfg.write_text(cfg.read_text().replace('git = "https://github.com/reilabs/lampe"\nrev = "main"\nsubDir = "',
            'path = "../../../.agent/v001/cache/lampe/'))
        published = pkg/"transpile_lampe"
        def files(base):
            return {p.relative_to(base): p.read_bytes() for p in base.rglob("*")
                    if p.is_file() and p.name!="TRUSTBOUNDARY.md" and ".lake" not in p.parts}
        require(files(raw)==files(published),f"{entry} extraction mismatch")
        print(entry,"extraction matched",flush=True)

def pins(path):
    return {p["name"]:(p["rev"],p["url"]) for p in json.loads(path.read_text())["packages"] if p["type"]=="git"}
expected=pins(tool/"Lampe/lake-manifest.json")
require(expected==pins(Path("lake-manifest.json")),"Lake pin mismatch")
if not Path(".lake/packages/mathlib/.lake/build/lib/lean/Mathlib").exists():
    run("lake","exe","cache","get")
for name,(rev,url) in expected.items():
    require(output("git","-C",Path(".lake/packages")/name,"rev-parse","HEAD")==rev,name)
targets=[]
imports=[]
decls=[]
for c in selected:
    e=entries[c]
    targets.append(e["target"])
    imports.append(f"«{c}-0.0.0»")
    decls.extend(e["extraction"])
    if args[0]=="translate":
        continue
    for key,item in e["checks"].items():
        if args[0]=="check" and key!=args[2]:
            continue
        targets.append("+"+item["module"])
        imports.append(item["module"])
        decls.extend(item["declarations"])
if args==["clean"]:
    decls.extend(build["support"])
run("lake","build",*targets)
from concurrent.futures import ThreadPoolExecutor
decls = list(dict.fromkeys(decls))
if args == ["clean"]:
    require(set(decls)==set(build["axioms"]), "Full inventory differs from build record")
    for c in selected:
        require(set(entries[c]["checks"])=={"sat",*build["properties"][c]}, c+" missing checks")
env = dict(os.environ,LEAN_PATH=output("lake","env","printenv","LEAN_PATH"))
def inspect_group(task):
    index,group=task
    query = local/f"scratch/Inventory{index}.lean"
    query.write_text("".join(f"import {m}\n" for m in imports)+
        "open Lean\nset_option pp.universes false\n"+
        "".join(f"#check {d}\nrun_meta do\n  let ax ← collectAxioms \x60\x60{d}\n  IO.println (\"AX {d} \" ++ String.intercalate \",\" (ax.toList.map Name.toString).mergeSort)\n" for d in group))
    result = subprocess.run(["lean",query],env=env,text=True,stdout=subprocess.PIPE)
    if result.returncode:
        print(result.stdout)
        result.check_returncode()
    return result.stdout

jobs=4 if args==["clean"] else 1
with ThreadPoolExecutor(jobs) as pool:
    report="".join(pool.map(inspect_group, [(i,decls[i::jobs]) for i in range(jobs)]))
observed = {n:s.split(",") if s else [] for tag,n,s in
    (line.split(" ",2) for line in report.splitlines() if line.startswith("AX "))}
require(set(observed)==set(decls), "Incomplete kernel inventory")
for d,ax in observed.items():
    require("sorryAx" not in ax and ax==build["kernel_sets"][build["axioms"][d]],d+" unexpected axioms")
    print(d, "checked with",len(ax),"kernel dependencies")
(local/"logs/inventory.log").write_text(report)
print("PASS",len(decls),"declarations")
