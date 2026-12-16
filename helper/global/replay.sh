#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
root=$PWD
a=$root/.agent/v001
l=$a/cache/lampe
rev=f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4
unset LEAN_PATH LEAN_SRC_PATH
export LEAN_NUM_THREADS=${LEAN_NUM_THREADS:-5}
mkdir -p "$a"/{build,work/transpile,cache/home,logs,state,scratch,runs,tmp,artifacts}
if [[ ! -e $l/.git ]]; then
  git init -q "$l"
  git -C "$l" remote add origin https://github.com/PlanetMacro/lampe.git
  git -C "$l" fetch --depth 1 origin "$rev"
  git -C "$l" checkout -q --detach FETCH_HEAD
fi
[[ $(git -C "$l" rev-parse HEAD) == "$rev" ]]
git -C "$l" diff --exit-code HEAD
(cd "$l" && CARGO_PROFILE_DEV_DEBUG=0 cargo +1.90.0 build --locked -j 7 --bin lampe)
if [[ ! -f $l/Lampe/.lake/build/lib/lean/Lampe.olean ]]; then
  (cd "$l/Lampe" && lake exe cache get && lake build Lampe)
fi
for n in "$@"; do
  case $n in bid_range|price_band) ;; *) exit 2 ;; esac
  pkg=$root/crates/$n
  dest=$pkg/transpile_lampe
  t=$(mktemp -d "$a/work/transpile/$n.XXXXXXXX")
  mkdir "$t/out"
  cp -r "$pkg"/{src,Nargo.toml,Prover.toml} "$t/"
  HOME="$a/cache/home" "$l/target/debug/lampe" --root "$t" --target "$t/out"
  raw=$t/out/lampe
  sed -i '/^git =/d; /^rev =/d; s|^subDir = "|path = "../../../.agent/v001/cache/lampe/|' "$raw/lakefile.toml"
  for f in "$raw"/*; do diff -ru "$dest/${f##*/}" "$f"; done
  (
    cd "$dest"
    mkdir -p .lake
    if [[ ! -e .lake/packages ]]; then ln -s "$l/Lampe/.lake/packages" .lake/packages; fi
    lake build
    python3 - "$l" <<'PY'
import json,sys,subprocess
from pathlib import Path
l=Path(sys.argv[1])
def pins(path):
    return json.loads(path.read_text())['packages']
def git(rows):
    return {p['name']:(p['url'],p['rev']) for p in rows if p['type']=='git'}
rows=pins(Path("lake-manifest.json"))
assert git(rows)==git(pins(l/'Lampe/lake-manifest.json'))
assert {Path(p['dir']).resolve() for p in rows if p['type']=='path'}=={l/'Lampe',l/'stdlib/lampe'}
for name,(_,rev) in git(rows).items():
    assert subprocess.check_output(['git','-C','.lake/packages/'+name,'rev-parse','HEAD'],text=True).strip()==rev
PY
    lake env printenv LEAN_PATH > "$a/state/$n.path"
  )
done
