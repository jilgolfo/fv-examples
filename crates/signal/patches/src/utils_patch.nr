// rln.nr acir-lean patch file utils.nr
// Original https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr
// acir-lean https://github.com/jilgolfo/acir-lean/tree/9d9d4c69bcb58d050d2348526a6c6f3774320397 | Noir 1.0.0 https://github.com/noir-lang/noir/tree/275d3ab1a5c916c6ea73e8d6b943f685f574500c | Lean 4.35.0 https://github.com/leanprover/lean4/tree/eb6cafb7290e8bd5f2937522d8d804f58f02bafc
// * reason: Noir 1.0.0 moved the fixed-arity Poseidon hashes out of std.
// equivalence argument: The pinned library uses the same [0, inputs...] state, x5 permutation tables and output lane zero.
use poseidon::poseidon::bn254::hash_2;

use crate::DEPTH;

pub fn compute_merkle_root(leaf: Field, path_indices: [Field; DEPTH], siblings: [Field; DEPTH]) -> Field {
    let n = siblings.len();
    let mut current = leaf;

    for i in 0..n {
        let is_right = (path_indices[i] == 1) as bool;
        let nodes = [current, siblings[i]];
        // * reason: Noir 1.0.0 requires u32 array indices.
        // equivalence argument: A Boolean converts to 0 or 1 at both widths. Its complement selects the other node.
        let (hash_left, hash_right) = (nodes[is_right as u32], nodes[1 - is_right as u32]);
        current = hash_2([hash_left, hash_right]);
    };

    current
}

pub fn less_than(message_id: Field, limit: Field) {
    let message_id: u32 = message_id as u32;
    let limit: u32 = limit as u32;

    assert(message_id < limit, "Value exceeds the maximum allowed");
}
