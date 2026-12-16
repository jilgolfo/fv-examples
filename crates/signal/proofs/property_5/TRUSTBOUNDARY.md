# Trust boundary for signal P5.1 · Strict counter order

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#p-5)

## Claim

The soundness claim for `signal::main` uses the [`v001` translation](../../transpile_acir_lean/TRUSTBOUNDARY.md#case-analysis).

For every upper-accepted ABI pair, the full message ID is strictly below the full user limit.

$`R^{\mathrm{upper}}(x,w)\Rightarrow [m]\lt [L]`$

## Case analysis

**SIG-01 · The full message ID can exceed the user limit.** The [entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L31-L39) sends the original ID to the share hash, while [`less_than`](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) compares its low 32 bits. The [range condition](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L41-L57) requires the full ID to fit and be below the limit. Both P3.1 and P5.1 are disproven by the [same assignment](../property_3/Counterexample.lean#L20-L46).

**Consequence.** At limit 4, ID 4,294,967,299 passes as 3 in the comparison. Relative to the sample using ID 3, the same secret, limit, siblings, directions, message coordinate and external nullifier produce the same root but a different share and internal nullifier. The accepted ID is outside the permitted range. This demonstrates an extra nullifier for the checked example. The example establishes no result about a live service or about distinctness for all such IDs.

**Correction for the stated contract.** Constrain the original private ID and limit to the 32-bit domain before comparing them. Use those same values in the hash inputs. The [conditional order theorem](../property_5/theorem_5.lean#L26) explains why an ID bound suffices for full order once the current comparison holds.

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| [P5](../../specification/SPECIFICATION.md#p-5) · The full message ID is strictly below the full user limit. | not in the circuit | [refutation](../property_5/theorem_5.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [less_than](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) | none found |

The [entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L40) accepts two full fields. The [comparison helper](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) casts both to `u32` and checks the resulting values. Neither the [patched caller](../../patches/src/main_patch.nr#L20-L46) nor the [patched helper](../../patches/src/utils_patch.nr#L26-L31) adds a bound on either original. The hash import and path index changes do not affect these casts. The [certified comparison](../../transpile_acir_lean/Cert/P3.lean#L1271-L1296) uses wires 4430 and 4436 after separate decompositions of 2 and 1. The [reference](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L41-L57) applies the width and strict order to the original numbers. [D2](../../specification/SPEC_DECISIONS.md#2-final-interpretations) instantiates the parameter at 32 bits for this entry. The [limit in the leaf and ID in the share](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L24-L39) remain full fields. The commitment and nullifier calculations do not require that the original values fit the comparator width. The [opcode binding](../property_8/Binding.lean#L55-L61) connects the full list of constraints to [both casts and the comparison](../property_5/Comparison.lean#L46-L53). [Cast soundness](../property_3/Cast.lean#L39-L44) discharges all five arithmetic premises of the [wide truncation lemma](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Gadgets/TruncField.lean#L106-L110). The result identifies the quotient and remainder. It does not force the quotient to zero.

### Checked evidence

[`RLN.Signal.fullOrder_refuted`](../property_5/theorem_5.lean#L12) proves the negation with no hypotheses. The [lower execution](../property_3/Counterexample.lean#L34) fixes the complete original ABI pair. [Lower implies upper](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Proofs/SemRun.lean#L108-L116) supplies the same accepted pair for soundness. This is an assignment-level result for the certified patched build.

The [input](../property_3/helper/global/Prover.toml) changes one supplied coordinate from the [honest case](../satisfiability/helper/global/Prover.toml). Nargo produced the [witness](../property_3/Witness.lean#L5418). The [executor replay](../../../../shared_proof_support/helper/global/replay.py#L153-L184) reported both sides accepted. Lean checked [acceptance and the relevant predicates](../property_3/Counterexample.lean#L34-L43) on that same assignment. This refutes the original claim. It does not settle whether the public vector admits some other ideal witness or whether a deployed application would accept it.

**What follows from acceptance.** [`residue_order`](../property_5/theorem_5.lean#L19) proves the low ID is below both the low limit and the full limit. With this in-range limit, failure of either clause entails failure of the other. [`idWidth_of_limitWidth_and_order`](../property_3/theorem_3.lean#L18) derives the ID bound from a bounded limit and full order. For an accepted pair, [`order_if_id_fits`](../property_5/theorem_5.lean#L26) derives full order from the ID bound alone. The [results table](../../specification/SPEC_DECISIONS.md#3-results-and-limits) keeps the original condition and the proved guarantee side by side.

## Circuit trust boundary

No additional mathematical premise enters the checked negation or the upper-side implication for the weaker statement. The following checks apply to protocol use. No implementation of the external components is in the selected tree.

- **Full counters** · [unresolved]

  The proof relation must constrain the original private ID and limit for the [strict checks](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L41-L57). An issuer may enforce the limit for protocol use if [registration](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L51-L62) and authenticated membership bind the same full value. The ID is private. A verifier of the [five public fields](../../specification/SPECIFICATION.md#6-public-inputs) cannot check its width directly. Honest witness generation does not establish a bound for every accepted assignment.

- **Message and rate policy** · [unresolved]

  The application must match the coordinate to the [actual message](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L25-L35), bind the [external nullifier](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L69-L76) to the epoch and application, and enforce the [duplicate and recovery policy](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L37-L49). A hash equation does not establish collision resistance, a unique author or correct use of a share.

See the [integration requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) for the entry.

<details>
<summary>Compiler assumptions</summary>

No compiler-generated axiom occurs in the checked declarations. [`fullOrder_refuted`](../property_5/theorem_5.lean#L12) concerns the [patched build](../../specification/SPECIFICATION.md#compatibility-patches). Transferring its result to the original source or a deployment requires the [correspondence checks](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary).

- [`A-BYTES` and `A-ENCODING`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L81-L82) · [unresolved]

  The [relation](../../transpile_acir_lean/ABI.lean#L49-L50) uses the [certified program](../../transpile_acir_lean/Cert/P4.lean#L35). Its checked encoding must be the one extracted and interpreted by the consumer.
- [`A-ABI`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L85) · [unresolved]

  The compiler and verifier must agree with the [input readers and public order](../../transpile_acir_lean/ABI.lean#L22-L47) for [the entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42).
- [`A-BACKEND`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L83-L89) · [unresolved]

  The argument uses a lower counterexample and its lift to upper acceptance. To apply the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L19-L31) to Barretenberg 6.0.0, backend acceptance must imply upper acceptance, and lower acceptance must suffice for backend acceptance. No deployed verifier was checked.

</details>

<details>
<summary>Lean standard assumptions</summary>

This agent review accepts the standard axioms below and assumes [kernel correctness](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L80). The [replay check](../../../../shared_proof_support/helper/global/replay.py#L201-L222) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). The negation uses no choice. Each line of the table groups declarations with identical dependencies. The paths below show how each standard axiom enters the principal results.

| Exact transitive axioms | Checked declarations |
| --- | --- |
| `propext`, `Quot.sound` | [`RLN.Signal.fullOrder_refuted`](theorem_5.lean#L12)<br>[`RLN.Signal.LargeId.lower`](../property_3/Counterexample.lean#L34)<br>[`RLN.Signal.LargeId.upper`](../property_3/Counterexample.lean#L37)<br>[`RLN.Signal.LargeId.facts`](../property_3/Counterexample.lean#L40)<br>[`RLN.Signal.honest`](../property_8/Honest.lean#L11)<br>[`crates.signal.proofs.property_3.Witness.accepted`](../property_3/Witness.lean#L5418)<br>[`crates.signal.proofs.property_3.Witness.acceptsPublic`](../property_3/Witness.lean#L5430) |
| `propext` | [`crates.signal.proofs.property_3.Witness.publicInputs_eq`](../property_3/Witness.lean#L5426) |
| `propext`, `Classical.choice`, `Quot.sound` | [`RLN.Signal.residue_order`](theorem_5.lean#L19)<br>[`RLN.Signal.order_if_id_fits`](theorem_5.lean#L26)<br>[`RLN.Signal.ordered_residues`](Residues.lean#L8)<br>[`RLN.Signal.counter_facts`](Comparison.lean#L46)<br>[`RLN.Signal.cast_sound`](../property_3/Cast.lean#L39)<br>[`RLN.Signal.less_sound`](Comparison.lean#L30)<br>[`RLN.Signal.accepted_iff`](../property_8/Binding.lean#L58)<br>[`RLN.Signal.opcode_binding`](../property_8/Binding.lean#L55) |

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1608-L1615) · [resolved]

  Propositional extensionality lets the proof rewrite equivalent propositions.

  [`fullOrder_refuted`](theorem_5.lean#L12) → [`upper`](../property_3/Counterexample.lean#L37) → [`accepted`](../property_3/Witness.lean#L5418) → [`AcirLib.accepts_of_checkMain`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Opcode.lean#L91-L100) → [`AcirLib.accepts_of_checkMain._simp_1_2`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Opcode.lean#L91-L100) → `propext`

  [`residue_order`](theorem_5.lean#L19) → [`ordered_residues`](Residues.lean#L8) → [`accepted_iff`](../property_8/Binding.lean#L58) → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  Quotient soundness underlies function extensionality.

  [`fullOrder_refuted`](theorem_5.lean#L12) → [`upper`](../property_3/Counterexample.lean#L37) → `LargeId.private_fixed` → [`funext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L578-L592) → `Quot.sound`

  [`residue_order`](theorem_5.lean#L19) → [`ordered_residues`](Residues.lean#L8) → [`accepted_iff`](../property_8/Binding.lean#L58) → `code_run` → `levels_run` → `forall_congr` → [`funext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L578-L592) → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L844-L865) · [resolved]

  Classical decidability uses choice, including in generated arithmetic and logical proof terms.

  [`residue_order`](theorem_5.lean#L19) → [`ordered_residues`](Residues.lean#L8) → [`counter_facts`](Comparison.lean#L46) → [`less_sound`](Comparison.lean#L30) → `less_sound._proof_1_1` → [`Classical.byContradiction`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L137-L139) → [`Classical.propDecidable`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L81-L88) → `Classical.choice`

</details>
