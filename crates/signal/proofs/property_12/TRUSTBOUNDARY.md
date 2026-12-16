# Trust boundary for signal Q4.1 · Limit width

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#q-4)

## Claim

The completeness claim for `signal::main` uses the [`v001` translation](../../transpile_acir_lean/TRUSTBOUNDARY.md#case-analysis).

For every specification-valid ABI pair, construct a lower-accepted extension. Realize the second cast with zero high part and the original limit as residue.

$`S(x,w)\Rightarrow\exists t,\ \mathrm{Run}^{\mathrm{lower}}(x,w,t)\land Q_4(x,w,t)`$

$`t_{4435}=0,\ t_{4436}=L`$

Here the stated ideal includes the binary path, both full 32-bit bounds, strict order and all three output equations.

## Case analysis

**Verified.** The second decomposition has quotient zero and the full limit as remainder.

The [wide decomposition](../property_11/Wide.lean#L11-L60) and [counter construction](../property_13/Counters.lean#L25) work for the second input as well. Under the limit bound, [the second quotient vanishes and the remainder equals the full limit](../property_16/Joint.lean#L19-L24). [Q4](../property_16/Intervals.lean#L48-L49) fixes wires 4435 and 4436. Strict order already excludes a zero limit.

[Opcode equality and execution equivalence](../property_8/Binding.lean#L55-L61) tie the proof to the [actual ABI relation](../../transpile_acir_lean/ABI.lean#L33-L50). [One construction](../property_16/Joint.lean#L38) realizes all seven local predicates on that execution.

The [caller](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L31-L32) passes both complete fields to [`less_than`](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24). The [same casts](../../patches/src/utils_patch.nr#L26-L31) preserve the values on the [ideal domain](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L41-L57) with the width chosen in [D2](../../specification/SPEC_DECISIONS.md#2-final-interpretations).

The [field assumption in the tool guide](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L84) is unnecessary here. The [generator certificates](../property_16/Units.lean#L192-L208) establish the inverse needed by the [selector construction](../property_9/Path.lean#L9-L20). The zero difference uses its own branch. The proof assumes no honesty of unconstrained calls.

### Checked evidence

[`RLN.Signal.limit_complete`](../property_12/theorem_12.lean#L12) takes an arbitrary public vector `v`, private vector `w` and only the stated premise `h` of [`Ideal v w`](../property_8/Statement.lean#L29-L31). This means binary directions, both original 32-bit bounds, strict order and all three output equations. The lower assignment has exactly those public and private values.

## Circuit trust boundary

No additional mathematical premise enters the checked construction. The ideal predicates define the domain of completeness. The following checks apply to protocol use. No implementation of the external components is in the selected tree.

- **Full counters** · [unresolved]

  The proof relation must constrain the original private ID and limit for the [strict checks](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L41-L57). An issuer may enforce the limit for protocol use if [registration](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L51-L62) and authenticated membership bind the same full value. The ID is private. A verifier of the [five public fields](../../specification/SPECIFICATION.md#6-public-inputs) cannot check its width directly. Honest witness generation does not establish a bound for every accepted assignment.

- **Membership** · [unresolved]

  The registrar must set the [stake-backed limit](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/smart_contract.md#L35-L42) and maintain the [rate tree](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L51-L62). The verifier must authenticate the returned root against the allowed set and account for [revocation](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/smart_contract.md#L54-L56).

- **Message and rate policy** · [unresolved]

  The application must match the coordinate to the [actual message](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L25-L35), bind the [external nullifier](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L69-L76) to the epoch and application, and enforce the [duplicate and recovery policy](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L37-L49). A hash equation does not establish collision resistance, a unique author or correct use of a share.

See the [integration requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) for the entry.

<details>
<summary>Compiler assumptions</summary>

No compiler-generated axiom occurs in the checked declarations. [`limit_complete`](../property_12/theorem_12.lean#L12) concerns the [patched build](../../specification/SPECIFICATION.md#compatibility-patches). Transferring its result to the original source or a deployment requires the [correspondence checks](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary).

- [`A-BYTES` and `A-ENCODING`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L81-L82) · [unresolved]

  The [relation](../../transpile_acir_lean/ABI.lean#L49-L50) uses the [certified program](../../transpile_acir_lean/Cert/P4.lean#L35). Its checked encoding must be the one extracted and interpreted by the consumer.
- [`A-ABI`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L85) · [unresolved]

  The compiler and verifier must agree with the [input readers and public order](../../transpile_acir_lean/ABI.lean#L22-L47) for [the entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42).
- [`A-BACKEND`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L83-L89) · [unresolved]

  The argument uses a lower construction. To apply the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L19-L31) to Barretenberg 6.0.0, backend acceptance must imply upper acceptance, and lower acceptance must suffice for backend acceptance. No deployed verifier was checked.

</details>

<details>
<summary>Lean standard assumptions</summary>

This agent review accepts the standard axioms below and assumes [kernel correctness](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L80). The [replay check](../../../../shared_proof_support/helper/global/replay.py#L201-L222) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). Each line of the table groups declarations with identical dependencies. The paths below show how each standard axiom enters the principal results.

| Exact transitive axioms | Checked declarations |
| --- | --- |
| `propext`, `Classical.choice`, `Quot.sound` | [`RLN.Signal.limit_complete`](theorem_12.lean#L12)<br>[`RLN.Signal.realize`](../property_16/Joint.lean#L38)<br>[`RLN.Signal.joint_of_execution`](../property_16/Joint.lean#L14)<br>[`RLN.Signal.construct`](../property_16/Construct.lean#L79)<br>[`RLN.Signal.inverse_exists`](../property_16/Units.lean#L203)<br>[`RLN.Signal.Pratt.field_units`](../property_16/Units.lean#L192)<br>[`RLN.Signal.counter_facts`](../property_5/Comparison.lean#L46)<br>[`RLN.Signal.decompose`](../property_11/Wide.lean#L34)<br>[`RLN.Signal.cast_sound`](../property_3/Cast.lean#L39) |
| `propext`, `Quot.sound` | [`RLN.Signal.segment_of_run`](../property_16/Intervals.lean#L37) |

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1608-L1615) · [resolved]

  Propositional extensionality lets the proof rewrite equivalent propositions.

  [`limit_complete`](theorem_12.lean#L12) → [`realize`](../property_16/Joint.lean#L38) → [`joint_of_execution`](../property_16/Joint.lean#L14) → [`accepted_iff`](../property_8/Binding.lean#L58) → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  Quotient soundness underlies function extensionality.

  [`limit_complete`](theorem_12.lean#L12) → [`realize`](../property_16/Joint.lean#L38) → [`realize_residues`](../property_16/Construct.lean#L85) → [`construct`](../property_16/Construct.lean#L79) → [`original`](../property_16/Construct.lean#L42) → [`funext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L578-L592) → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L844-L865) · [resolved]

  Classical decidability uses choice, including in generated arithmetic and logical proof terms.

  [`limit_complete`](theorem_12.lean#L12) → [`realize`](../property_16/Joint.lean#L38) → [`joint_of_execution`](../property_16/Joint.lean#L14) → [`counter_facts`](../property_5/Comparison.lean#L46) → [`less_sound`](../property_5/Comparison.lean#L30) → `less_sound._proof_1_1` → [`Classical.byContradiction`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L137-L139) → [`Classical.propDecidable`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L81-L88) → `Classical.choice`

</details>
