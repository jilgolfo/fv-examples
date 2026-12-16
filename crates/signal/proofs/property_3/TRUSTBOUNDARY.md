# Trust boundary for signal P3.1 · Message ID width

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#p-3)

## Claim

For every upper-accepted ABI pair, the original message ID is below 2³².

$`R^{\mathrm{upper}}(x,w)\Rightarrow [m]\lt B`$

## Checked declaration

**Disproven.** [`RLN.Signal.idWidth_refuted`](../property_3/theorem_3.lean#L12) proves the negation with no hypotheses. The [lower execution](../property_3/Counterexample.lean#L34) fixes the complete original ABI pair. [Lower implies upper](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Proofs/SemRun.lean#L108-L116) supplies the same accepted pair for soundness. This is an assignment-level result for the certified patched build.

## Case analysis

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| [P3](../../specification/SPECIFICATION.md#p-3) · The original message ID is below 2³². | not in the circuit | [refutation](../property_3/theorem_3.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [less_than](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) | none found |

**Message ID 2³² + 3 passes with limit 4.** Raising ID 3 by 2³² keeps the root, x-coordinate and external nullifier fixed. Lean checked that both the share and nullifier change. P3 and P5 fail together.

The [entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L40) accepts two full fields. The [comparison helper](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) casts both to `u32` and checks the resulting values. Neither the [patched caller](../../patches/src/main_patch.nr#L20-L46) nor the [patched helper](../../patches/src/utils_patch.nr#L26-L31) adds a bound on either original. The hash import and path index changes do not affect these casts. The [certified comparison](../../transpile_acir_lean/Cert/P3.lean#L1271-L1296) uses wires 4430 and 4436 after separate decompositions of 2 and 1. The [reference](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L41-L57) applies the width and strict order to the numbers themselves. The [limit in the leaf and ID in the share](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L24-L39) remain full fields. The commitment and nullifier calculations do not require that the original values fit the comparator width. The [opcode binding](../property_8/Binding.lean#L55-L61) and [two decompositions with the comparison](../property_5/Comparison.lean#L46) cover both calls and rule out relying on other constraints for the full check.

The [input](../property_3/helper/global/Prover.toml) changes one supplied coordinate from the [honest case](../satisfiability/helper/global/Prover.toml). Nargo produced the [witness](../property_3/Witness.lean#L5418). Both executable checks passed. Lean checked [acceptance and the relevant predicates](../property_3/Counterexample.lean#L34-L43) on that same assignment. This refutes the original claim. It does not settle whether the public vector admits some other ideal witness or whether a deployed application would accept it.

**What follows from acceptance.** [`id_residue`](../property_3/theorem_3.lean#L24) proves the low 32 bits of the ID are below both 2³² − 1 and the full limit. This joint violation is necessary for the chosen in-range limit. [`idWidth_of_limitWidth_and_order`](../property_3/theorem_3.lean#L18) derives the ID bound from a bounded limit and full order. For an accepted pair, [`order_if_id_fits`](../property_5/theorem_5.lean#L26) derives full order from the ID bound alone. The [decision log](../../specification/SPEC_DECISIONS.md#3-left-out-of-the-ideal-specification) keeps the original condition and the proved guarantee side by side.

## Circuit trust boundary

The Lean negation and the weaker implication need no external premise. The following checks concern protocol use.

- **Counter domain** · [unresolved]

  The proof relation must bind the full private ID to its range for the strict interpretation. An issuer can constrain the limit at registration if authenticated membership binds that same full limit. Neither the caller nor an enforcement proof is in scope. The verifier sees the [public vector](../../specification/SPECIFICATION.md#6-public-inputs), without either counter. A convention in an honest witness generator cannot guarantee the original implication.

<details>
<summary>Compiler assumptions</summary>

- `A-BYTES`, `A-ENCODING`, `A-ABI` and `A-BACKEND` · [unresolved]

  The [lower witness](../property_3/Counterexample.lean#L34) uses the [certified program](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary) and the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L14-L33). Source equivalence, the compatibility changes and backend correspondence matter when transferring this result. The executor supplies data. No compiler-generated axioms were found.

</details>

<details>
<summary>Lean standard assumptions</summary>

[Replay](../../../../AGENTS.md#replay) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). This agent review accepts the standard axioms used by the negation and its supplement. The following dependency paths show one route per axiom for each. The negation uses no choice.

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1612) · [resolved]

  [`idWidth_refuted`](../property_3/theorem_3.lean#L12) → `LargeId.upper` → `crates.signal.proofs.property_3.Witness.accepted` → `AcirLib.accepts_of_checkMain` → `AcirLib.accepts_of_checkMain._simp_1_2` → `propext`

  [`id_residue`](../property_3/theorem_3.lean#L24) → `ordered_residues` → `accepted_iff` → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  [`idWidth_refuted`](../property_3/theorem_3.lean#L12) → `LargeId.upper` → `LargeId.private_fixed` → `funext` → `Quot.sound`

  [`id_residue`](../property_3/theorem_3.lean#L24) → `id_residue._proof_1_1` → `Lean.Omega.combo_sat'` → `Lean.Omega.Coeffs.combo_eq_smul_add_smul` → `Lean.Omega.IntList.combo_eq_smul_add_smul` → `funext` → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L865) · [resolved]

  [`id_residue`](../property_3/theorem_3.lean#L24) → `ordered_residues` → `counter_facts` → `less_sound` → `less_sound._proof_1_1` → `Classical.byContradiction` → `Classical.propDecidable` → `Classical.choice`

</details>
