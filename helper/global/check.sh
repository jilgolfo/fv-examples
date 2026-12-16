#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
a=$PWD/.agent/v001
n=$1
case $n in bid_range) ns=Bid ;; price_band) ns=Price ;; *) exit 2 ;; esac
[[ $2 == satisfiability ]]
bash helper/global/replay.sh "$n"
export LEAN_PATH="$a/build:$(cat "$a/state/$n.path")"
for f in crates/shared_proof_support/satisfiability/Steps.lean crates/$n/proofs/satisfiability/{Witness,theorem}.lean; do
  mkdir -p "$a/build/$(dirname "$f")"
  lean -s 65536 -o "$a/build/${f%.lean}.olean" "$f"
done
cat > "$a/scratch/$n-verify.lean" <<EOF
import crates.$n.proofs.satisfiability.theorem
#print axioms $ns.satisfiable
EOF
lean "$a/scratch/$n-verify.lean"
