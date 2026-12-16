// rln.nr acir-lean patch file main.nr
// Original https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr
// acir-lean https://github.com/jilgolfo/acir-lean/tree/9d9d4c69bcb58d050d2348526a6c6f3774320397 | Noir 1.0.0 https://github.com/noir-lang/noir/tree/275d3ab1a5c916c6ea73e8d6b943f685f574500c | Lean 4.35.0 https://github.com/leanprover/lean4/tree/eb6cafb7290e8bd5f2937522d8d804f58f02bafc
mod utils;

// * reason: Noir 1.0.0 moved the fixed-arity Poseidon hashes out of std.
// equivalence argument: The pinned library uses the same [0, inputs...] state, x5 permutation tables and output lane zero.
use poseidon::poseidon::bn254::{hash_1, hash_2, hash_3};

use utils::{compute_merkle_root, less_than};

global DEPTH: u32 = 16;

struct Output {
    y: Field,
    root: Field,
    nullifier: Field,
}

fn main(
    identity_secret: Field,
    user_message_limit: Field,
    message_id: Field,
    siblings: [Field; DEPTH],
    path_indices: [Field; DEPTH],
    x: pub Field,
    external_nullifier: pub Field,
) -> pub Output {
    // Calculating leaf of a Merkle Tree
    let identity_commitment = hash_1([identity_secret]);
    let rate_commitment = hash_2([identity_commitment, user_message_limit]);

    // Membership check
    let root = compute_merkle_root(rate_commitment, path_indices, siblings);

    // message_id range check
    less_than(message_id, user_message_limit);

    // SSS share calculation
    let a1 = hash_3([identity_secret, external_nullifier, message_id]);
    let y = identity_secret + a1 * x;

    // nullifier calculation
    let nullifier = hash_1([a1]);

    Output {y, root, nullifier}
}
