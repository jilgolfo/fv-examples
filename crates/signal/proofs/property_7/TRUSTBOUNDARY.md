# Trust boundary for signal P7.1 · Internal nullifier

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#p-7)

## Claim

The soundness claim for `signal::main` uses the [`v001` translation](../../transpile_acir_lean/TRUSTBOUNDARY.md#case-analysis).

For every upper-accepted ABI pair, the internal nullifier hashes that same three-input slope.

$`R^{\mathrm{upper}}(x,w)\Rightarrow n=H_1(H_3(s,e,m))`$

## Case analysis

**Verified.** The unary nullifier uses exactly the slope from the share equation.

[The coefficient](../property_6/Share.lean#L13) at wire 4704 uses wires 0, 36 and 2. [The final hash](../property_6/Share.lean#L22) fixes wire 39 to its unary hash. The same coefficient enters the [share](../property_6/Share.lean#L17). This is an equation on the full ID, with no collision resistance or uniqueness hypothesis.

[Opcode equality and execution equivalence](../property_8/Binding.lean#L55-L61) tie the proof to the [actual ABI relation](../../transpile_acir_lean/ABI.lean#L33-L50).

The [original calculation](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L34-L41) and [staged calculation](../../patches/src/main_patch.nr#L39-L47) use the [specified input order](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L92-L95) for the slope and the same slope for both outputs.

### Checked evidence

[`RLN.Signal.nullifier_sound`](../property_7/theorem_7.lean#L12) takes arbitrary public and private vectors `v` and `w`. Its only hypothesis `h` is upper acceptance of the same pair. No direction, width or order assumption narrows the input domain.

## Circuit trust boundary

No additional mathematical premise enters the checked implication. The following checks apply to protocol use. No implementation of the external components is in the selected tree.

- **Message and rate policy** · [unresolved]

  The application must match the coordinate to the [actual message](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L25-L35), bind the [external nullifier](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L69-L76) to the epoch and application, and enforce the [duplicate and recovery policy](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L37-L49). A hash equation does not establish collision resistance, a unique author or correct use of a share.

See the [integration requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) for the entry.

<details>
<summary>Compiler assumptions</summary>

No compiler-generated axiom occurs in the checked declarations. [`nullifier_sound`](../property_7/theorem_7.lean#L12) concerns the [patched build](../../specification/SPECIFICATION.md#compatibility-patches). Transferring its result to the original source or a deployment requires the [correspondence checks](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary).

- [`A-BYTES` and `A-ENCODING`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L81-L82) · [unresolved]

  The [relation](../../transpile_acir_lean/ABI.lean#L49-L50) uses the [certified program](../../transpile_acir_lean/Cert/P4.lean#L35). Its checked encoding must be the one extracted and interpreted by the consumer.
- [`A-ABI`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L85) · [unresolved]

  The compiler and verifier must agree with the [input readers and public order](../../transpile_acir_lean/ABI.lean#L22-L47) for [the entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42).
- [`A-BACKEND`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L83-L89) · [unresolved]

  The argument uses an upper premise. To apply the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L19-L31) to Barretenberg 6.0.0, backend acceptance must imply upper acceptance, and lower acceptance must suffice for backend acceptance. No deployed verifier was checked.

</details>

<details>
<summary>Lean standard assumptions</summary>

This agent review accepts the standard axioms below and assumes [kernel correctness](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L80). The [replay check](../../../../shared_proof_support/helper/global/replay.py#L201-L222) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). Each line of the table groups declarations with identical dependencies. The paths below show how each standard axiom enters the principal results.

| Exact transitive axioms | Checked declarations |
| --- | --- |
| `propext`, `Classical.choice`, `Quot.sound` | [`RLN.Signal.nullifier_sound`](theorem_7.lean#L12)<br>[`RLN.Signal.slope_output`](../property_6/Share.lean#L13)<br>[`RLN.Signal.null_output`](../property_6/Share.lean#L22)<br>[`RLN.Signal.accepted_iff`](../property_8/Binding.lean#L58)<br>[`RLN.Signal.opcode_binding`](../property_8/Binding.lean#L55) |
| `propext` | [`RLN.Poseidon.ternary_ordered`](../../../../shared_proof_support/poseidon/Ordered.lean#L10)<br>[`RLN.Poseidon.slopeBlock_ok`](../../../../shared_proof_support/poseidon/Slope.lean#L361)<br>[`RLN.Poseidon.unary_ordered`](../../../../shared_proof_support/poseidon/Ordered.lean#L8)<br>[`RLN.Poseidon.commitBlock_ok`](../../../../shared_proof_support/poseidon/Unary.lean#L346) |

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1608-L1615) · [resolved]

  Propositional extensionality lets the proof rewrite equivalent propositions.

  [`nullifier_sound`](theorem_7.lean#L12) → [`accepted_iff`](../property_8/Binding.lean#L58) → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  Quotient soundness underlies function extensionality.

  [`nullifier_sound`](theorem_7.lean#L12) → [`accepted_iff`](../property_8/Binding.lean#L58) → `code_run` → `levels_run` → `forall_congr` → [`funext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L578-L592) → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L844-L865) · [resolved]

  Classical decidability uses choice, including in generated arithmetic and logical proof terms.

  [`nullifier_sound`](theorem_7.lean#L12) → [`accepted_iff`](../property_8/Binding.lean#L58) → `code_run` → `finish_run` → `combine_end` → `combine_end._proof_1_1` → `Lean.Grind.of_eq_eq_true` → [`Classical.propDecidable`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L81-L88) → `Classical.choice`

</details>
