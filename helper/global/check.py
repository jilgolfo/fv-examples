"""Rebuild the specified Lean import closure and check its kernel inventory."""
import concurrent.futures as cf
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

A = Path('.agent/v001').resolve()
V = json.loads(Path('build-parameters.json').read_text())['versions']['v001']


def check_kernel(files, declarations, env, tmp, tag):
    query = tmp / (tag + '.lean')
    imports = ''.join('import ' + mod + '\n' for mod in sorted(files))
    checks = ''.join(f'  showDeps "{name}" ``{name}\n' for name in sorted(declarations))
    query.write_text(imports + '''
open Lean
private def showDeps (label : String) (n : Name) : Elab.Command.CommandElabM Unit := do
  let deps ← collectAxioms n
  IO.println ("AX " ++ label ++ " " ++ String.intercalate "," (deps.toList.map Name.toString))
run_cmd do
''' + checks)
    output = subprocess.check_output(['lean', '-s', '65536', query], env=env, text=True)
    found = {}
    for line in output.splitlines():
        if line.startswith('AX '):
            _, name, names = line.split(' ', 2)
            found[name] = sorted(filter(None, names.split(',')))
    if set(found) != set(declarations):
        raise ValueError(f'Incomplete kernel inventory for {tag}')
    return found


def main(args):
    record = V['inventory']
    modules = record['modules']
    selected = set()
    def add(mod):
        if mod in selected:
            return
        selected.add(mod)
        for dep in modules[mod]['imports']:
            add(dep)

    if args == ['all']:
        entries = list(V['entries'])
        for mod in modules:
            add(mod)
    elif len(args) == 2 and args[0] in V['entries']:
        name, target = args
        entries = [name]
        rows = [V['entries'][name]['satisfiability']] + list(V['properties'][name].values())
        row = next(r for r in rows if str(r.get('file_id', 'satisfiability')) == target)
        add('.'.join(Path(row['theorem']).with_suffix('').parts))
    else:
        sys.exit('Use all or ENTRY {satisfiability|FILE_NUMBER}')
    for file, digest in record['sha256'].items():
        if hashlib.sha256(Path(file).read_bytes()).hexdigest() != digest:
            raise ValueError('Input digest mismatch: ' + file)
    subprocess.run(['bash','helper/global/replay.sh',*entries],check=True)
    tmp = Path(tempfile.mkdtemp(dir=A/'build', prefix='proofs-'))
    paths = [(A/'state'/(name+'.path')).read_text().strip() for name in entries]
    env = dict(os.environ, LEAN_PATH=os.pathsep.join([str(tmp),*paths]))
    env.pop('LEAN_SRC_PATH', None)

    def build(mod):
        src = Path(modules[mod]['source'])
        out = tmp / src.with_suffix('.olean')
        out.parent.mkdir(parents=True, exist_ok=True)
        subprocess.run(['lean','-s','65536','-o',out,src],env=env,check=True)
        print('Checked', mod, flush=True)

    def inspect(name):
        group = [m for m in selected if modules[m]['package'] == name]
        imports = group.copy()
        expected = {k:v for m in group for k,v in modules[m]['declarations'].items()}
        if name in entries:
            imports.append(f'«{name}-0.0.0».Extracted')
            expected.update(record['extractions'][name])
        if not expected:
            return 0
        actual = check_kernel(imports, expected, env, tmp, name)
        for decl, axioms in actual.items():
            if 'sorryAx' in axioms or axioms != expected[decl]:
                raise ValueError(f'Unexpected axioms for {decl}: {axioms}')
            print('Kernel', decl, len(axioms))
        return len(actual)

    with cf.ThreadPoolExecutor(max_workers=5) as pool:
        todo = selected.copy()
        while todo:
            ready = sorted(m for m in todo if todo.isdisjoint(modules[m]['imports']))
            if not ready:
                raise ValueError('Cyclic imports')
            list(pool.map(build, ready))
            todo.difference_update(ready)
        total = sum(pool.map(inspect, ['shared', *entries]))
    print(f'PASS {total} declarations in {len(selected)} proof modules and {len(entries)} translations')


if __name__ == '__main__':
    main(sys.argv[1:])
