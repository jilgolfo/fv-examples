# Trust boundary for signal P1.1 · Path directions

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#p-1)

## Claim

For every upper-accepted ABI pair, every original direction field is zero or one.

$`R^{\mathrm{upper}}(x,w)\Rightarrow \forall i\lt16,\ d_i\in\{0,1\}`$

## Checked declaration

**Disproven.** [`RLN.Signal.directions_refuted`](../property_1/theorem_1.lean#L13) proves the negation with no hypotheses. The [lower execution](../property_1/Counterexample.lean#L34) fixes the complete original ABI pair. [Lower implies upper](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Proofs/SemRun.lean#L108-L116) supplies the same accepted pair for soundness. This is an assignment-level result for the certified patched build.

## Case analysis

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| [P1](../../specification/SPECIFICATION.md#p-1) · Every original direction field is zero or one. | not in the circuit | [refutation](../property_1/theorem_1.lean#L13) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [compute_merkle_root](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) | none found |

**Direction 2 takes the same branch as 0.** A direction equal to 2 has the same five public values as the honest zero at level 0. Only P1 fails.

The [caller](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L29) provides sixteen fields. The [helper](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) tests equality to one and uses that Boolean for both indices. No check restricts the supplied field to the two values specified by the [Merkle path description](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L28-L35). The [patched helper](../../patches/src/utils_patch.nr#L10-L23) widens the derived Boolean indices from 8 to 32 bits and retains the equality. Both widths represent zero and one exactly. The [first certified selector](../../transpile_acir_lean/Cert/P2.lean#L665-L672) tests wire 19 and reads with wire 494 and its complement. The example changes the encoding and leaves the public root unchanged. The [opcode binding](../property_8/Binding.lean#L55-L61) extends the analysis to all sixteen selectors.

The [input](../property_1/helper/global/Prover.toml) changes one supplied coordinate from the [honest case](../satisfiability/helper/global/Prover.toml). Nargo produced the [witness](../property_1/Witness.lean#L5418). Both executable checks passed. Lean checked [acceptance and the relevant predicates](../property_1/Counterexample.lean#L34-L43) on that same assignment. This refutes the original claim. This public vector also admits the [honest binary path](../property_8/Honest.lean). The failure concerns the original private assignment.

**What follows from acceptance.** [`binary_path`](../property_1/theorem_1.lean#L20) proves that replacing each direction by its equality bit gives a binary path for the same root. [`normalized_acceptance`](../property_8/theorem_8.lean#L57) even supplies a lower execution for that path preserving all public values and both counters. The only premise is upper acceptance of the original pair. The [decision log](../../specification/SPEC_DECISIONS.md#3-left-out-of-the-ideal-specification) keeps the original condition and the proved guarantee side by side.

## Circuit trust boundary

The Lean negation and the weaker implication need no external premise. The following checks concern protocol use.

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

  [`directions_refuted`](../property_1/theorem_1.lean#L13) → `Nat.instNeZeroSucc` → `Nat.succ_ne_zero` → `not_false_eq_true` → `eq_true` → `propext`

  [`binary_path`](../property_1/theorem_1.lean#L20) → `normalized_root` → `normalized_root._simp_1_1` → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  [`directions_refuted`](../property_1/theorem_1.lean#L13) → `Direction.upper` → `Direction.private_fixed` → `funext` → `Quot.sound`

  [`binary_path`](../property_1/theorem_1.lean#L20) → `normalized_root` → `funext` → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L865) · [resolved]

  [`binary_path`](../property_1/theorem_1.lean#L20) → `root_sound` → `accepted_iff` → … → `combine_end._proof_1_1` → `Lean.Grind.of_eq_eq_true` → `Classical.propDecidable` → `Classical.choice`

</details>
