# Trust boundary for signal P-shared.1 · Full soundness

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#combined)

## Claim

Every upper-accepted pair meets the entire ideal relation on the same public and private values.

$`R^{\mathrm{upper}}(x,w)\Rightarrow S(x,w)`$

## Checked declaration

**Disproven.** [`RLN.Signal.signalIdeal_refuted`](../property_8/theorem_8.lean#L17) proves the negation with no hypotheses. The [lower execution](../property_1/Counterexample.lean#L34) fixes the complete original ABI pair. [Lower implies upper](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Proofs/SemRun.lean#L108-L116) supplies the same accepted pair for soundness. This is an assignment-level result for the certified patched build.

## Case analysis

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| [P1](../../specification/SPECIFICATION.md#p-1) · Every original direction field is zero or one. | not in the circuit | [refutation](../property_1/theorem_1.lean#L13) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [compute_merkle_root](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) | none found |
| [P2](../../specification/SPECIFICATION.md#p-2) · The root comes from the unary identity commitment, the full limit and all sixteen ordered pair hashes. | proved | [proof](../property_2/theorem_2.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [compute_merkle_root](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) · [Poseidon](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L40) | not needed |
| [P3](../../specification/SPECIFICATION.md#p-3) · The original message ID is below 2³². | not in the circuit | [refutation](../property_3/theorem_3.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [less_than](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) | none found |
| [P4](../../specification/SPECIFICATION.md#p-4) · The original user limit is below 2³². | not in the circuit | [refutation](../property_4/theorem_4.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [less_than](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) | none found |
| [P5](../../specification/SPECIFICATION.md#p-5) · The full message ID is strictly below the full user limit. | not in the circuit | [refutation](../property_5/theorem_5.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [less_than](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) | none found |
| [P6](../../specification/SPECIFICATION.md#p-6) · The share is the secret plus the slope times the signal coordinate, with the full ID in the slope. | proved | [proof](../property_6/theorem_6.lean#L11) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [Poseidon](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L40) | not needed |
| [P7](../../specification/SPECIFICATION.md#p-7) · The internal nullifier hashes that same three-input slope. | proved | [proof](../property_7/theorem_7.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [Poseidon](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L40) | not needed |

**Accepted paths and counters can violate the ideal.** The single nonbinary direction suffices to falsify the conjunction. The ID and limit cases give independent evidence about counter enforcement.

The [caller](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L29) provides sixteen fields. The [helper](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) tests equality to one and uses that Boolean for both indices. No check restricts the supplied field to the two values specified by the [Merkle path description](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L28-L35). The [patched helper](../../patches/src/utils_patch.nr#L10-L23) widens the derived Boolean indices from 8 to 32 bits and retains the equality. Both widths represent zero and one exactly. The [first certified selector](../../transpile_acir_lean/Cert/P2.lean#L665-L672) tests wire 19 and reads with wire 494 and its complement. The example changes the encoding and leaves the public root unchanged.

The [entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L40) accepts two full fields. The [comparison helper](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) casts both to `u32` and checks the resulting values. Neither the [patched caller](../../patches/src/main_patch.nr#L20-L46) nor the [patched helper](../../patches/src/utils_patch.nr#L26-L31) adds a bound on either original. The hash import and path index changes do not affect these casts. The [certified comparison](../../transpile_acir_lean/Cert/P3.lean#L1271-L1296) uses wires 4430 and 4436 after separate decompositions of 2 and 1. The [reference](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L41-L57) applies the width and strict order to the numbers themselves. The [limit in the leaf and ID in the share](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L24-L39) remain full fields. The commitment and nullifier calculations do not require that the original values fit the comparator width. See the [large ID](../property_3/Counterexample.lean#L34-L46) and [large limit](../property_4/Counterexample.lean#L34-L46) assignments for the two separate counter cases. The [opcode binding](../property_8/Binding.lean#L55-L61) extends the analysis to all sixteen selectors.

The [input](../property_1/helper/global/Prover.toml) changes one supplied coordinate from the [honest case](../satisfiability/helper/global/Prover.toml). Nargo produced the [witness](../property_1/Witness.lean#L5418). Both executable checks passed. Lean checked [acceptance and the relevant predicates](../property_1/Counterexample.lean#L34-L43) on that same assignment. This refutes the original claim. This public vector also admits the [honest binary path](../property_8/Honest.lean). The failure concerns the original private assignment.

**What follows from acceptance.** [`signal_sound`](../property_8/theorem_8.lean#L25) combines all three output equations with a binary interpretation of the path and the effective counter bounds. [`signal_exact`](../property_8/theorem_8.lean#L46) proves that the [output equations and strict order of the residues](../property_8/Statement.lean#L24-L34) characterize acceptance on either side. By [`ideal_iff_on_accepted`](../property_8/theorem_8.lean#L38), the exact remaining conditions on an accepted pair are binary original directions and both original 32-bit bounds. These are conclusions to check, never assumptions of the refutation. The [decision log](../../specification/SPEC_DECISIONS.md#3-left-out-of-the-ideal-specification) keeps the original condition and the proved guarantee side by side.

## Circuit trust boundary

The Lean negation and the weaker implication need no external premise. The following checks concern protocol use.

- **Counter domain** · [unresolved]

  The proof relation must bind the full private ID to its range for the strict interpretation. An issuer can constrain the limit at registration if authenticated membership binds that same full limit. Neither the caller nor an enforcement proof is in scope. The verifier sees the [public vector](../../specification/SPECIFICATION.md#6-public-inputs), without either counter. A convention in an honest witness generator cannot guarantee the original implication.

- **Path encoding** · [unresolved]

  If the original private direction encoding matters, the proof relation must constrain it or separately bind evidence of that constraint. An external root check cannot distinguish the two paths in this example. The registry must still authenticate the root for protocol use. No such verifier is in scope.

<details>
<summary>Compiler assumptions</summary>

- `A-BYTES`, `A-ENCODING`, `A-ABI` and `A-BACKEND` · [unresolved]

  The [lower witness](../property_1/Counterexample.lean#L34) uses the [certified program](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary) and the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L14-L33). Source equivalence, the compatibility changes and backend correspondence matter when transferring this result. The executor supplies data. No compiler-generated axioms were found.

</details>

<details>
<summary>Lean standard assumptions</summary>

[Replay](../../../../AGENTS.md#replay) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). This agent review accepts the standard axioms used by the negation and its supplement. The following dependency paths show one route per axiom for each. The negation uses no choice.

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1612) · [resolved]

  [`signalIdeal_refuted`](../property_8/theorem_8.lean#L17) → `Nat.instNeZeroSucc` → `Nat.succ_ne_zero` → `not_false_eq_true` → `eq_true` → `propext`

  [`signal_sound`](../property_8/theorem_8.lean#L25) → `nullifier_sound` → `accepted_iff` → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  [`signalIdeal_refuted`](../property_8/theorem_8.lean#L17) → `Direction.upper` → `Direction.private_fixed` → `funext` → `Quot.sound`

  [`signal_sound`](../property_8/theorem_8.lean#L25) → `binary_path` → `normalized_root` → `funext` → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L865) · [resolved]

  [`signal_sound`](../property_8/theorem_8.lean#L25) → `share_sound` → `share_output` → `share_iff` → `share_iff._proof_1_2` → `Lean.Grind.of_eq_eq_true` → `Classical.propDecidable` → `Classical.choice`

</details>
