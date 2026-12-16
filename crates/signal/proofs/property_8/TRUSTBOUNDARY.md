# Trust boundary for signal P-shared.1 · Full soundness

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#combined)

## Claim

The soundness claim for `signal::main` uses the [`v001` translation](../../transpile_acir_lean/TRUSTBOUNDARY.md#case-analysis).

Every upper-accepted pair meets the entire ideal relation on the same public and private values.

$`R^{\mathrm{upper}}(x,w)\Rightarrow S(x,w)`$

## Case analysis

**Disproven.** [SIG-01](../property_3/TRUSTBOUNDARY.md#case-analysis) admits an ID exceeding the limit at the same root. [SIG-02](../property_4/TRUSTBOUNDARY.md#case-analysis) admits a large limit at a different root. [SIG-03](../property_1/TRUSTBOUNDARY.md#case-analysis) admits a nonbinary direction without changing any public field. Any one failing condition suffices to refute the ideal on the supplied assignment. The next table separates the failed requirements from the three output equations that hold universally.

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| [P1](../../specification/SPECIFICATION.md#p-1) · Every original direction field is zero or one. | not in the circuit | [refutation](../property_1/theorem_1.lean#L13) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [compute_merkle_root](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) | none found |
| [P2](../../specification/SPECIFICATION.md#p-2) · The root comes from the unary identity commitment, the full limit and all sixteen ordered pair hashes. | proved | [proof](../property_2/theorem_2.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [compute_merkle_root](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) · [Poseidon](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L40) | not needed |
| [P3](../../specification/SPECIFICATION.md#p-3) · The original message ID is below 2³². | not in the circuit | [refutation](../property_3/theorem_3.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [less_than](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) | none found |
| [P4](../../specification/SPECIFICATION.md#p-4) · The original user limit is below 2³². | not in the circuit | [refutation](../property_4/theorem_4.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [less_than](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) | none found |
| [P5](../../specification/SPECIFICATION.md#p-5) · The full message ID is strictly below the full user limit. | not in the circuit | [refutation](../property_5/theorem_5.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [less_than](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) | none found |
| [P6](../../specification/SPECIFICATION.md#p-6) · The share is the secret plus the slope times the signal coordinate, with the full ID in the slope. | proved | [proof](../property_6/theorem_6.lean#L11) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [Poseidon](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L40) | not needed |
| [P7](../../specification/SPECIFICATION.md#p-7) · The internal nullifier hashes that same three-input slope. | proved | [proof](../property_7/theorem_7.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [Poseidon](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L40) | not needed |

The [caller](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L29) provides sixteen fields. The [helper](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) tests equality to one and uses that Boolean for both indices. No check restricts the supplied field to the two values specified by the [Merkle path description](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L28-L35). The [patched helper](../../patches/src/utils_patch.nr#L10-L23) widens the derived Boolean indices from 8 to 32 bits and retains the equality. Both widths represent zero and one exactly. The [first certified selector](../../transpile_acir_lean/Cert/P2.lean#L665-L672) tests wire 19 and reads with wire 494 and its complement. At any level, [the read equations](../property_1/Selector.lean#L8-L19) constrain [the derived flag](../property_1/Selector.lean#L90-L95). The example changes only the encoding and leaves the public root unchanged.

The [entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L40) accepts two full fields. The [comparison helper](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) casts both to `u32` and checks the resulting values. Neither the [patched caller](../../patches/src/main_patch.nr#L20-L46) nor the [patched helper](../../patches/src/utils_patch.nr#L26-L31) adds a bound on either original. The hash import and path index changes do not affect these casts. The [certified comparison](../../transpile_acir_lean/Cert/P3.lean#L1271-L1296) uses wires 4430 and 4436 after separate decompositions of 2 and 1. The [reference](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L41-L57) applies the width and strict order to the original numbers. [D2](../../specification/SPEC_DECISIONS.md#2-final-interpretations) instantiates the parameter at 32 bits for this entry. The [limit in the leaf and ID in the share](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L24-L39) remain full fields. The commitment and nullifier calculations do not require that the original values fit the comparator width. See the [large ID](../property_3/Counterexample.lean#L34-L46) and [large limit](../property_4/Counterexample.lean#L34-L46) assignments for the two separate counter cases. The [opcode binding](../property_8/Binding.lean#L55-L61) extends the analysis to all sixteen selectors.

### Checked evidence

[`RLN.Signal.signalIdeal_refuted`](../property_8/theorem_8.lean#L17) proves the negation with no hypotheses. The [lower execution](../property_1/Counterexample.lean#L34) fixes the complete original ABI pair. [Lower implies upper](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Proofs/SemRun.lean#L108-L116) supplies the same accepted pair for soundness. This is an assignment-level result for the certified patched build.

The [input](../property_1/helper/global/Prover.toml) changes one supplied coordinate from the [honest case](../satisfiability/helper/global/Prover.toml). Nargo produced the [witness](../property_1/Witness.lean#L5418). The [executor replay](../../../../shared_proof_support/helper/global/replay.py#L153-L184) reported both sides accepted. Lean checked [acceptance and the relevant predicates](../property_1/Counterexample.lean#L34-L43) on that same assignment. This refutes the original claim. This public vector also admits the [honest binary path](../property_8/Honest.lean). The failure concerns the original private assignment.

**What follows from acceptance.** [`signal_sound`](../property_8/theorem_8.lean#L25) combines all three output equations with a binary interpretation of the path and the effective counter bounds. [`signal_exact`](../property_8/theorem_8.lean#L46) proves that the [output equations and strict order of the residues](../property_8/Statement.lean#L24-L34) characterize acceptance on either side. By [`ideal_iff_on_accepted`](../property_8/theorem_8.lean#L38), the exact remaining conditions on an accepted pair are binary original directions and both original 32-bit bounds. These are conclusions to check, never assumptions of the refutation. The [results table](../../specification/SPEC_DECISIONS.md#3-results-and-limits) keeps the original condition and the proved guarantee side by side.

The [field assumption in the tool guide](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L84) is unnecessary here. The [generator certificates](../property_16/Units.lean#L192-L208) establish the inverse needed by the [selector construction](../property_9/Path.lean#L9-L20). The zero difference uses its own branch. The proof assumes no honesty of unconstrained calls.

## Circuit trust boundary

No additional mathematical premise enters the checked negation or the upper-side implication for the weaker statement. The following checks apply to protocol use. No implementation of the external components is in the selected tree.

- **Full counters** · [unresolved]

  The proof relation must constrain the original private ID and limit for the [strict checks](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L41-L57). An issuer may enforce the limit for protocol use if [registration](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L51-L62) and authenticated membership bind the same full value. The ID is private. A verifier of the [five public fields](../../specification/SPECIFICATION.md#6-public-inputs) cannot check its width directly. Honest witness generation does not establish a bound for every accepted assignment.

- **Private path encoding** · [unresolved]

  When the [binary encoding](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L28-L35) itself matters, the proof relation must constrain each original direction or bind a separate proof of its range. A registrar comparing only the returned root cannot distinguish the two encodings in the [checked example](../property_1/Counterexample.lean#L40-L46).

- **Membership** · [unresolved]

  The registrar must set the [stake-backed limit](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/smart_contract.md#L35-L42) and maintain the [rate tree](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L51-L62). The verifier must authenticate the returned root against the allowed set and account for [revocation](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/smart_contract.md#L54-L56).

- **Message and rate policy** · [unresolved]

  The application must match the coordinate to the [actual message](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L25-L35), bind the [external nullifier](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L69-L76) to the epoch and application, and enforce the [duplicate and recovery policy](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L37-L49). A hash equation does not establish collision resistance, a unique author or correct use of a share.

See the [integration requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) for the entry.

<details>
<summary>Compiler assumptions</summary>

No compiler-generated axiom occurs in the checked declarations. [`signalIdeal_refuted`](../property_8/theorem_8.lean#L17) concerns the [patched build](../../specification/SPECIFICATION.md#compatibility-patches). Transferring its result to the original source or a deployment requires the [correspondence checks](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary).

- [`A-BYTES` and `A-ENCODING`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L81-L82) · [unresolved]

  The [relation](../../transpile_acir_lean/ABI.lean#L49-L50) uses the [certified program](../../transpile_acir_lean/Cert/P4.lean#L35). Its checked encoding must be the one extracted and interpreted by the consumer.
- [`A-ABI`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L85) · [unresolved]

  The compiler and verifier must agree with the [input readers and public order](../../transpile_acir_lean/ABI.lean#L22-L47) for [the entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42).
- [`A-BACKEND`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L83-L89) · [unresolved]

  The argument uses a lower counterexample and its lift to upper acceptance as well as a characterization of both sides. To apply the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L19-L31) to Barretenberg 6.0.0, backend acceptance must imply upper acceptance, and lower acceptance must suffice for backend acceptance. No deployed verifier was checked.

</details>

<details>
<summary>Lean standard assumptions</summary>

This agent review accepts the standard axioms below and assumes [kernel correctness](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L80). The [replay check](../../../../shared_proof_support/helper/global/replay.py#L201-L222) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). The negation uses no choice. Each line of the table groups declarations with identical dependencies. The paths below show how each standard axiom enters the principal results.

| Exact transitive axioms | Checked declarations |
| --- | --- |
| `propext`, `Quot.sound` | [`RLN.Signal.signalIdeal_refuted`](theorem_8.lean#L17)<br>[`RLN.Signal.Direction.lower`](../property_1/Counterexample.lean#L34)<br>[`RLN.Signal.Direction.upper`](../property_1/Counterexample.lean#L37)<br>[`RLN.Signal.Direction.facts`](../property_1/Counterexample.lean#L40)<br>[`RLN.Signal.honest`](Honest.lean#L11)<br>[`crates.signal.proofs.property_1.Witness.accepted`](../property_1/Witness.lean#L5418)<br>[`crates.signal.proofs.property_1.Witness.acceptsPublic`](../property_1/Witness.lean#L5430) |
| `propext` | [`crates.signal.proofs.property_1.Witness.publicInputs_eq`](../property_1/Witness.lean#L5426) |
| `propext`, `Classical.choice`, `Quot.sound` | [`RLN.Signal.signal_sound`](theorem_8.lean#L25)<br>[`RLN.Signal.ideal_iff_on_accepted`](theorem_8.lean#L38)<br>[`RLN.Signal.root_sound`](../property_2/theorem_2.lean#L12)<br>[`RLN.Signal.share_sound`](../property_6/theorem_6.lean#L11)<br>[`RLN.Signal.nullifier_sound`](../property_7/theorem_7.lean#L12)<br>[`RLN.Signal.binary_path`](../property_1/theorem_1.lean#L20)<br>[`RLN.Signal.residue_order`](../property_5/theorem_5.lean#L19)<br>[`RLN.Signal.id_residue`](../property_3/theorem_3.lean#L24)<br>[`RLN.Signal.limit_residue`](../property_4/theorem_4.lean#L19)<br>[`RLN.Signal.accepted_iff`](Binding.lean#L58)<br>[`RLN.Signal.opcode_binding`](Binding.lean#L55)<br>[`RLN.Signal.signal_exact`](theorem_8.lean#L46)<br>[`RLN.Signal.normalized_acceptance`](theorem_8.lean#L57)<br>[`RLN.Signal.realize_residues`](../property_16/Construct.lean#L85)<br>[`RLN.Signal.construct`](../property_16/Construct.lean#L79)<br>[`RLN.Signal.inverse_exists`](../property_16/Units.lean#L203)<br>[`RLN.Signal.Pratt.field_units`](../property_16/Units.lean#L192) |

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1608-L1615) · [resolved]

  Propositional extensionality lets the proof rewrite equivalent propositions.

  [`signalIdeal_refuted`](theorem_8.lean#L17) → `Nat.instNeZeroSucc` → `Nat.succ_ne_zero` → `not_false_eq_true` → `eq_true` → `propext`

  [`signal_sound`](theorem_8.lean#L25) → [`nullifier_sound`](../property_7/theorem_7.lean#L12) → [`accepted_iff`](Binding.lean#L58) → `propext`

  [`signal_exact`](theorem_8.lean#L46) → [`realize_residues`](../property_16/Construct.lean#L85) → [`accepted_iff`](Binding.lean#L58) → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  Quotient soundness underlies function extensionality.

  [`signalIdeal_refuted`](theorem_8.lean#L17) → [`upper`](../property_1/Counterexample.lean#L37) → `Direction.private_fixed` → [`funext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L578-L592) → `Quot.sound`

  [`signal_sound`](theorem_8.lean#L25) → [`binary_path`](../property_1/theorem_1.lean#L20) → [`normalized_root`](../property_1/Normalized.lean#L19) → [`funext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L578-L592) → `Quot.sound`

  [`signal_exact`](theorem_8.lean#L46) → [`realize_residues`](../property_16/Construct.lean#L85) → [`construct`](../property_16/Construct.lean#L79) → [`original`](../property_16/Construct.lean#L42) → [`funext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L578-L592) → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L844-L865) · [resolved]

  Classical decidability uses choice, including in generated arithmetic and logical proof terms.

  [`signal_sound`](theorem_8.lean#L25) → [`share_sound`](../property_6/theorem_6.lean#L11) → [`share_output`](../property_6/Share.lean#L17) → [`share_iff`](../property_6/Share.lean#L7) → `share_iff._proof_1_2` → `Lean.Grind.of_eq_eq_true` → [`Classical.propDecidable`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L81-L88) → `Classical.choice`

  [`signal_exact`](theorem_8.lean#L46) → [`realize_residues`](../property_16/Construct.lean#L85) → [`construct`](../property_16/Construct.lean#L79) → [`original`](../property_16/Construct.lean#L42) → `original._proof_1_9` → [`Classical.byContradiction`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L137-L139) → [`Classical.propDecidable`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L81-L88) → `Classical.choice`

</details>
