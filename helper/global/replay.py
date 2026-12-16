"""Run from the checkout root. An optional crate name limits the targets."""
import hashlib, json, os, re, shutil, subprocess as sp, sys
from pathlib import Path as P
from concurrent.futures import ThreadPoolExecutor

record=json.loads(P('build-parameters.json').read_text())['versions']['v001']
names=list(record['entries'])
if sys.argv[1:]:
    assert sys.argv[1] in names
    names=[sys.argv[1]]
a=P('.agent/v001').resolve()
l=P(os.environ.get('LEDGER_LAMPE',a/'cache/lampe')).resolve()
rev='f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4'
out=a/'build/lean'
for d in [out,a/'logs',a/'work/transpile',a/'state']: d.mkdir(parents=True,exist_ok=True)
os.environ.update(LEAN_NUM_THREADS='5',CARGO_PROFILE_DEV_DEBUG='0')
def run(*args,**kw): sp.run(args,check=True,**kw)
def get(*args,**kw): return sp.check_output(args,text=True,**kw).strip()
if not l.exists():
    run('git','init',l)
    run('git','fetch','--depth=1','https://github.com/PlanetMacro/lampe.git',rev,cwd=l)
    run('git','checkout','--detach','FETCH_HEAD',cwd=l)
def check(path,pin):
    assert get('git','rev-parse','HEAD',cwd=path)==pin
    run('git','diff','--quiet','HEAD',cwd=path)
check(l,rev)
assert 'version 4.29.1' in get('lean','--version')
std=l/'stdlib/lampe'
if not __debug__: raise RuntimeError('Run Python without optimization')
run('cargo','+1.90.0','build','--locked','-j6',cwd=l)
if not (l/'Lampe/.lake/build/lib/lean/Lampe.olean').exists():
    run('lake','exe','cache','get',cwd=l/'Lampe')
packages=std/'.lake/packages'
packages.parent.mkdir(exist_ok=True)
if not packages.exists(): packages.symlink_to(l/'Lampe/.lake/packages')
run('lake','build','«std-1.0.0-beta.14».Extracted',cwd=std)
for pin in json.loads((l/'Lampe/lake-manifest.json').read_text())['packages']:
    check(packages/pin['name'],pin['rev'])
path=get('lake','env','printenv','LEAN_PATH',cwd=std)
os.environ['LEAN_PATH']=str(out)+':'+':'.join(str((std/x).resolve()) for x in path.split(':'))
(a/'state/path').write_text(os.environ['LEAN_PATH'])
def extract(n):
    pkg=P('crates')/n
    dest=pkg/'transpile_lampe'
    stage=a/'work/transpile/crates'/n
    if stage.exists(): shutil.rmtree(stage)
    shutil.copytree(pkg/'src',stage/'src')
    shutil.copy(pkg/'Nargo.toml',stage)
    run(l/'target/debug/lampe','--root',stage,'--target',stage)
    src=stage/'lampe'
    cfg=src/'lakefile.toml'
    cfg.write_text(re.sub(r'git = .*\nrev = .*\nsubDir = "', 'path = "../../../.agent/v001/cache/lampe/',cfg.read_text()))
    for f in src.rglob('*'):
        if f.is_file(): assert f.read_bytes()==(dest/f.relative_to(src)).read_bytes(),f
    assert {f.relative_to(src) for f in src.rglob('*.lean')}=={f.relative_to(dest) for f in dest.rglob('*.lean')}
for n in names: extract(n)
def digest(b): return hashlib.sha256(b).hexdigest()
roots=[P('crates')/n/'transpile_lampe' for n in names]
mods={str(f.relative_to(root).with_suffix('')):(root,f) for root in roots for f in root.rglob('*.lean')}
for folder in [P('crates/shared_proof_support'),*(P('crates')/n/'proofs' for n in names)]:
    for f in folder.rglob('*.lean'):
        mods[str(f.with_suffix(''))]=(P('.'),f)
def dependencies(f):
    for line in f.read_text().splitlines():
        if line.startswith('import '):
            k='/'.join(x.strip('«»') for x in re.findall(r'«[^»]+»|[^.\s]+',line[7:]))
            if k in mods: yield k
deps={k:list(dependencies(f)) for k,(_,f) in mods.items()}
done={}
def build(k):
    root,f=mods[k]
    sig=digest(f.read_bytes()+str([rev,'4.29.1',*(done[x] for x in deps[k])]).encode())
    obj=out/(k+'.olean')
    obj.parent.mkdir(exist_ok=True,parents=True)
    stamp=obj.with_suffix('.checked')
    log=a/'logs'/(k.replace('/','_')+'.log')
    if stamp.exists() and obj.exists() and log.exists() and stamp.read_text()==sig+digest(obj.read_bytes())+digest(log.read_bytes()):
        print('reuse',k,flush=True)
    else:
        print('check',k,flush=True)
        with log.open('w') as stream:
            result=sp.run(['lean','-j2','-s65536','-R',root,'-o',obj,f],stdout=stream,stderr=sp.STDOUT)
        if result.returncode or 'sorry' in log.read_text():
            print(log.read_text(),flush=True)
            raise RuntimeError(k)
        stamp.write_text(sig+digest(obj.read_bytes())+digest(log.read_bytes()))
    return k,sig
with ThreadPoolExecutor(5) as pool:
    while len(done)<len(mods):
        batch=[k for k in mods if k not in done and all(x in done for x in deps[k])]
        assert batch
        done.update(pool.map(build,batch))
print('Checked',len(done),'modules')
kernel=json.loads(P('helper/global/kernel.json').read_text())
checked=set()
def compare(targets,log):
    actual={t:set() for t in targets}
    for line in log.read_text().splitlines():
        k,x=line.split()
        actual[k].add(x)
    for k,xs in actual.items():
        expected=set().union(*(kernel['groups'][key] for key in kernel['declarations'][k]))
        assert xs==expected and 'sorryAx' not in xs, (k,xs^expected)
    return set(targets)
def query(n):
    ns='«'+n+'-0.0.0»'
    targets=[ns+'.env','«'+n+'-0.0.0::main»']
    if n=='allow_list': targets+=['«allow_list-0.0.0::position»']
    if n=='secret_commitment': targets+=['«std-1.0.0-beta.14::hash::blake3»']
    src='import '+ns+'.Extracted\n'
    decls=record.get('proofs',{}).get(n,{})
    for module,roots in decls.items():
        src+='import '+module+'\n'
        targets+=['Ledger.'+n+'.'+root for root in roots]
    if n==names[0]: targets+=record['shared_proofs']
    src+='open Lean\n'
    src+='run_cmd do\n  for n in ['+', '.join('``'+t for t in targets)+'] do\n    for ax in (← collectAxioms n) do\n      IO.println s!"{n} {ax}"\n'
    f=a/'state'/(n+'.lean')
    stamp=f.with_suffix('.sha256')
    sig=digest((src+str(sorted((k,x) for k,x in done.items() if n+'-' in k or '/'+n+'/' in k))).encode())
    log=a/'logs'/(n+'.axioms')
    if stamp.exists() and log.exists() and stamp.read_text()==sig+digest(log.read_bytes()):
        print('reuse inventory',n)
        return compare(targets,log)
    f.write_text(src)
    res=get('lean','-j2',f)
    assert 'sorryAx' not in res
    (a/'logs'/(n+'.axioms')).write_text(res+'\n')
    stamp.write_text(sig+digest(log.read_bytes()))
    print(n,len(res.splitlines()),'dependencies')
    return compare(targets,log)
with ThreadPoolExecutor(5) as pool:
    for batch in pool.map(query,names): checked.update(batch)
if len(sys.argv)==1: assert checked==set(kernel['declarations'])
print('Matched',len(checked),'declarations')

