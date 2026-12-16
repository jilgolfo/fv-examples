# Trust boundary for signal P1.1 · Path directions

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#p-1)

## Claim

The soundness claim for `signal::main` uses the [`v001` translation](../../transpile_acir_lean/TRUSTBOUNDARY.md#case-analysis).

For every upper-accepted ABI pair, every original direction field is zero or one.

$`R^{\mathrm{upper}}(x,w)\Rightarrow \forall i\lt16,\ d_i\in\{0,1\}`$

## Case analysis

**SIG-03 · The path selector permits nonbinary fields.** The [helper](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) tests whether the field is one. The [specified path](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L28-L32) requires each input to be a bit. The first direction can be 2 in place of zero with the entire public vector unchanged. This disproves the input encoding requirement.

**Consequence.** The original private representation is not canonical. Every such path has an equivalent binary encoding. The example supplies no evidence of a different root or a false membership claim. If the encoding is required, constrain each original direction to zero or one.

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| [P1](../../specification/SPECIFICATION.md#p-1) · Every original direction field is zero or one. | not in the circuit | [refutation](../property_1/theorem_1.lean#L13) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [compute_merkle_root](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) | none found |

The [caller](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L29) provides sixteen fields. The [helper](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) tests equality to one and uses that Boolean for both indices. No check restricts the supplied field to the two values specified by the [Merkle path description](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L28-L35). The [patched helper](../../patches/src/utils_patch.nr#L10-L23) widens the derived Boolean indices from 8 to 32 bits and retains the equality. Both widths represent zero and one exactly. The [first certified selector](../../transpile_acir_lean/Cert/P2.lean#L665-L672) tests wire 19 and reads with wire 494 and its complement. At any level, [the read equations](../property_1/Selector.lean#L8-L19) constrain [the derived flag](../property_1/Selector.lean#L90-L95). The example changes only the encoding and leaves the public root unchanged. The [opcode binding](../property_8/Binding.lean#L55-L61) extends the analysis to all sixteen selectors.

### Checked evidence

[`RLN.Signal.directions_refuted`](../property_1/theorem_1.lean#L13) proves the negation with no hypotheses. The [lower execution](../property_1/Counterexample.lean#L34) fixes the complete original ABI pair. [Lower implies upper](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Proofs/SemRun.lean#L108-L116) supplies the same accepted pair for soundness. This is an assignment-level result for the certified patched build.

The [input](../property_1/helper/global/Prover.toml) changes one supplied coordinate from the [honest case](../satisfiability/helper/global/Prover.toml). Nargo produced the [witness](../property_1/Witness.lean#L5418). The [executor replay](../../../../shared_proof_support/helper/global/replay.py#L153-L184) reported both sides accepted. Lean checked [acceptance and the relevant predicates](../property_1/Counterexample.lean#L34-L43) on that same assignment. This refutes the original claim. This public vector also admits the [honest binary path](../property_8/Honest.lean). The failure concerns the original private assignment.

**What follows from acceptance.** [`binary_path`](../property_1/theorem_1.lean#L20) proves that replacing each direction by its equality bit gives a binary path for the same root. [`normalized_acceptance`](../property_8/theorem_8.lean#L57) even supplies a lower execution for that path preserving all public values and both counters. The only premise is upper acceptance of the original pair. The [results table](../../specification/SPEC_DECISIONS.md#3-results-and-limits) keeps the original condition and the proved guarantee side by side.

## Circuit trust boundary

No additional mathematical premise enters the checked negation or the upper-side implication for the weaker statement. The following checks apply to protocol use. No implementation of the external components is in the selected tree.

- **Private path encoding** · [unresolved]

  When the [binary encoding](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L28-L35) itself matters, the proof relation must constrain each original direction or bind a separate proof of its range. A registrar comparing only the returned root cannot distinguish the two encodings in the [checked example](../property_1/Counterexample.lean#L40-L46).

- **Membership** · [unresolved]

  The registrar must set the [stake-backed limit](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/smart_contract.md#L35-L42) and maintain the [rate tree](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L51-L62). The verifier must authenticate the returned root against the allowed set and account for [revocation](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/smart_contract.md#L54-L56).

See the [integration requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) for the entry.

<details>
<summary>Compiler assumptions</summary>

No compiler-generated axiom occurs in the checked declarations. [`directions_refuted`](../property_1/theorem_1.lean#L13) concerns the [patched build](../../specification/SPECIFICATION.md#compatibility-patches). Transferring its result to the original source or a deployment requires the [correspondence checks](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary).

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
| `propext`, `Quot.sound` | [`RLN.Signal.directions_refuted`](theorem_1.lean#L13)<br>[`RLN.Signal.Direction.lower`](Counterexample.lean#L34)<br>[`RLN.Signal.Direction.upper`](Counterexample.lean#L37)<br>[`RLN.Signal.Direction.facts`](Counterexample.lean#L40)<br>[`RLN.Signal.honest`](../property_8/Honest.lean#L11)<br>[`crates.signal.proofs.property_1.Witness.accepted`](Witness.lean#L5418)<br>[`crates.signal.proofs.property_1.Witness.acceptsPublic`](Witness.lean#L5430)<br>[`RLN.Signal.normalized_root`](Normalized.lean#L19) |
| `propext` | [`crates.signal.proofs.property_1.Witness.publicInputs_eq`](Witness.lean#L5426)<br>[`RLN.Signal.normalized_bits`](Normalized.lean#L9)<br>[`RLN.Signal.normalized_order`](Normalized.lean#L14) |
| `propext`, `Classical.choice`, `Quot.sound` | [`RLN.Signal.binary_path`](theorem_1.lean#L20)<br>[`RLN.Signal.Choice.selected`](Selector.lean#L90)<br>[`RLN.Signal.reads_run`](Selector.lean#L56)<br>[`RLN.Signal.accepted_iff`](../property_8/Binding.lean#L58)<br>[`RLN.Signal.opcode_binding`](../property_8/Binding.lean#L55) |

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1608-L1615) · [resolved]

  Propositional extensionality lets the proof rewrite equivalent propositions.

  [`directions_refuted`](theorem_1.lean#L13) → `Nat.instNeZeroSucc` → `Nat.succ_ne_zero` → `not_false_eq_true` → `eq_true` → `propext`

  [`binary_path`](theorem_1.lean#L20) → [`normalized_root`](Normalized.lean#L19) → `normalized_root._simp_1_1` → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  Quotient soundness underlies function extensionality.

  [`directions_refuted`](theorem_1.lean#L13) → [`upper`](Counterexample.lean#L37) → `Direction.private_fixed` → [`funext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L578-L592) → `Quot.sound`

  [`binary_path`](theorem_1.lean#L20) → [`normalized_root`](Normalized.lean#L19) → [`funext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L578-L592) → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L844-L865) · [resolved]

  Classical decidability uses choice, including in generated arithmetic and logical proof terms.

  [`binary_path`](theorem_1.lean#L20) → [`root_sound`](../property_2/theorem_2.lean#L12) → [`accepted_iff`](../property_8/Binding.lean#L58) → `code_run` → `finish_run` → `combine_end` → `combine_end._proof_1_1` → `Lean.Grind.of_eq_eq_true` → [`Classical.propDecidable`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L81-L88) → `Classical.choice`

</details>
