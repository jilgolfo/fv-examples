// rln.nr acir-lean patch file main.nr
// Original https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr
// acir-lean https://github.com/jilgolfo/acir-lean/tree/9d9d4c69bcb58d050d2348526a6c6f3774320397 | Noir 1.0.0 https://github.com/noir-lang/noir/tree/275d3ab1a5c916c6ea73e8d6b943f685f574500c | Lean 4.35.0 https://github.com/leanprover/lean4/tree/eb6cafb7290e8bd5f2937522d8d804f58f02bafc
// * reason: Noir 1.0.0 moved the fixed-arity Poseidon hashes out of std.
// equivalence argument: The pinned library uses the same [0, inputs...] state, x5 permutation tables and output lane zero.
use poseidon::poseidon::bn254::hash_1;

fn main(
    identity_secret: Field,
    _address: pub Field,
) -> pub Field {
    hash_1([identity_secret])
}
