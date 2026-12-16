# Trust boundary for signal P-shared.1 · Full soundness

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#combined)

## Claim

Every upper-accepted pair meets the entire ideal relation on the same public and private values.

$`R^{\mathrm{upper}}(x,w)\Rightarrow S(x,w)`$

## Checked declaration

[`RLN.Signal.signalIdeal_refuted`](theorem_8.lean#L12) proves the negation with no hypotheses. The [lower execution](../property_1/Counterexample.lean#L34) fixes the complete original ABI pair. [Lower implies upper](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Proofs/SemRun.lean#L108-L116) supplies the same accepted pair for soundness. This is an assignment-level result about the certified patched build.

## Case analysis

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| Every original direction field is zero or one. | not in the circuit | [refutation](../property_1/theorem_1.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [compute_merkle_root](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) | none found |
| The root comes from the unary identity commitment, the full limit and all sixteen ordered pair hashes. | proof open | none | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [compute_merkle_root](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) · [Poseidon](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L40) | not needed |
| The original message ID is below 2³². | not in the circuit | [refutation](../property_3/theorem_3.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [less_than](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) | none found |
| The original user limit is below 2³². | not in the circuit | [refutation](../property_4/theorem_4.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [less_than](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) | none found |
| The full message ID is strictly below the full user limit. | not in the circuit | [refutation](../property_5/theorem_5.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [less_than](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) | none found |
| The share is the secret plus the slope times the signal coordinate, with the full ID in the slope. | proof open | none | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [Poseidon](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L40) | not needed |
| The internal nullifier hashes that same three-input slope. | proof open | none | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [Poseidon](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L40) | not needed |

**Accepted paths and counters can violate the ideal.** The single nonbinary direction suffices to falsify the conjunction. The ID and limit cases give independent evidence about counter enforcement.

The [caller](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L29) provides sixteen fields. The [helper](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) tests equality to one and uses that Boolean for both indices. No check restricts the supplied field to the two values specified by the [Merkle path description](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L28-L35). The [patched helper](../../patches/src/utils_patch.nr#L10-L23) widens the derived Boolean indices from 8 to 32 bits and retains the equality. Both widths represent zero and one exactly. The [first certified selector](../../transpile_acir_lean/Cert/P2.lean#L665-L672) tests wire 19 and reads with wire 494 and its complement. The example changes the encoding and leaves the public root unchanged.

The [entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L40) accepts two full fields. The [comparison helper](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) casts both to `u32` and checks the resulting values. Neither the [patched caller](../../patches/src/main_patch.nr#L20-L46) nor the [patched helper](../../patches/src/utils_patch.nr#L26-L31) adds a bound on either original. The hash import and path index changes do not affect these casts. The [certified comparison](../../transpile_acir_lean/Cert/P3.lean#L1271-L1296) uses wires 4430 and 4436 after separate decompositions of 2 and 1. The [reference](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L41-L57) applies the width and strict order to the numbers themselves. The [limit in the leaf and ID in the share](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L24-L39) remain full fields. The commitment and nullifier calculations do not require that the original values fit the comparator width. The remaining task is to derive the root, share and internal nullifier equations for every accepted assignment by relating the field equations to the reference permutation.

The [input](../property_1/helper/global/Prover.toml) changes one supplied coordinate from the [honest case](../satisfiability/helper/global/Prover.toml). Nargo produced the [witness](../property_1/Witness.lean#L5418). Both executable checks passed. Lean checked [acceptance and the relevant predicates](../property_1/Counterexample.lean#L34-L43) on that same assignment. The original soundness claim is disproven. No conclusion about a live service follows from this example.

## Circuit trust boundary

The Lean negation needs no external premise. The following condition concerns protocol use.

- **Counter domain** · [unresolved]

  The proof relation must bind the full private ID to its range for the strict interpretation. An issuer can constrain the limit at registration if authenticated membership binds that same full limit. Neither the caller nor an enforcement proof is in scope. The verifier sees the [public vector](../../specification/SPECIFICATION.md#6-public-inputs), without either counter. A convention in an honest witness generator cannot guarantee the original implication.

<details>
<summary>Compiler assumptions</summary>

- `A-BYTES`, `A-ENCODING`, `A-ABI` and `A-BACKEND` · [unresolved]

  The [lower witness](../property_1/Counterexample.lean#L34) uses the [certified program](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary) and the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L14-L33). Source equivalence, the compatibility changes and backend correspondence matter when transferring this result. The executor supplies data. No compiler-generated axioms were found.

</details>

<details>
<summary>Lean standard assumptions</summary>

[Replay](../../../../AGENTS.md#replay) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). This agent review accepts the two standard axioms used by the [negation](theorem_8.lean#L12). See also the [honest witness inventory](../satisfiability/TRUSTBOUNDARY.md#circuit-trust-boundary).

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1612) · [resolved]

  [`Witness.accepted`](../property_1/Witness.lean#L5418) depends on simplification in [`accepts_of_checkMain`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Opcode.lean#L91-L100). The [public values](../property_1/Witness.lean#L5426) use [block lookup](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Witness.lean#L20-L27).
- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  The [upper case](../property_1/Counterexample.lean#L37) imports the [certified witness](../property_1/Witness.lean#L5418) and uses the [acceptance lemma](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Opcode.lean#L91-L100). The [private vector equality](../property_1/Counterexample.lean#L23-L32) uses `funext` to fix both arrays.

</details>
