# Trust boundary for signal Q2.1 · Commitments and Merkle root

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#q-2)

## Claim

The completeness claim for `signal::main` uses the [`v001` translation](../../transpile_acir_lean/TRUSTBOUNDARY.md#case-analysis).

For every specification-valid ABI pair, construct a lower-accepted extension. Realize the identity and rate hashes and the entire ordered path, returning the specified root.

$`S(x,w)\Rightarrow\exists t,\ \mathrm{Run}^{\mathrm{lower}}(x,w,t)\land Q_2(x,w,t)`$

$`t_{38}=r=r_{16}\text{ with the rate leaf and all path hashes.}`$

Here the stated ideal includes the binary path, both full 32-bit bounds, strict order and all three output equations.

## Case analysis

**Verified.** The same extension realizes the leaf, every path prefix and the exact returned root.

The [prefix equality](theorem_10.lean#L12-L14) covers the rate leaf at length zero and the public root at length sixteen. The [extension](../property_9/Path.lean#L59) builds all ordered pairs while retaining the prior wires. [Q2](../property_16/Intervals.lean#L43-L45) includes the unary and rate hashes, all path hashes and the final link to wire 38.

[Opcode equality and execution equivalence](../property_8/Binding.lean#L55-L61) tie the proof to the [actual ABI relation](../../transpile_acir_lean/ABI.lean#L33-L50). [One construction](../property_16/Joint.lean#L38) realizes all seven local predicates on that execution.

The [caller](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L24-L29) and [loop](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) implement the [two leaf hashes](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L85-L89) and [path ordering](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L28-L35). The [patch](../../patches/src/utils_patch.nr#L10-L24) preserves the order for each equality outcome.

The [field assumption in the tool guide](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L84) is unnecessary here. The [generator certificates](../property_16/Units.lean#L192-L208) establish the inverse needed by the [selector construction](../property_9/Path.lean#L9-L20). The zero difference uses its own branch. The proof assumes no honesty of unconstrained calls.

### Checked evidence

[`RLN.Signal.path_complete`](../property_10/theorem_10.lean#L16) takes an arbitrary public vector `v`, private vector `w` and only the stated premise `h` of [`Ideal v w`](../property_8/Statement.lean#L29-L31). This means binary directions, both original 32-bit bounds, strict order and all three output equations. The lower assignment has exactly those public and private values.

## Circuit trust boundary

No additional mathematical premise enters the checked construction. The ideal predicates define the domain of completeness. The following checks apply to protocol use. No implementation of the external components is in the selected tree.

- **Membership** · [unresolved]

  The registrar must set the [stake-backed limit](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/smart_contract.md#L35-L42) and maintain the [rate tree](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L51-L62). The verifier must authenticate the returned root against the allowed set and account for [revocation](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/smart_contract.md#L54-L56).

See the [integration requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) for the entry.

<details>
<summary>Compiler assumptions</summary>

No compiler-generated axiom occurs in the checked declarations. [`path_complete`](../property_10/theorem_10.lean#L16) concerns the [patched build](../../specification/SPECIFICATION.md#compatibility-patches). Transferring its result to the original source or a deployment requires the [correspondence checks](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary).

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
| `propext`, `Classical.choice`, `Quot.sound` | [`RLN.Signal.path_complete`](theorem_10.lean#L16)<br>[`RLN.Signal.realize`](../property_16/Joint.lean#L38)<br>[`RLN.Signal.joint_of_execution`](../property_16/Joint.lean#L14)<br>[`RLN.Signal.construct`](../property_16/Construct.lean#L79)<br>[`RLN.Signal.inverse_exists`](../property_16/Units.lean#L203)<br>[`RLN.Signal.Pratt.field_units`](../property_16/Units.lean#L192)<br>[`RLN.Signal.path_prefix`](../property_2/Merkle.lean#L33)<br>[`RLN.Signal.root_output`](../property_2/Merkle.lean#L44)<br>[`RLN.Signal.leaf_output`](../property_2/Merkle.lean#L10)<br>[`RLN.Signal.pair_output`](../property_2/Merkle.lean#L18) |
| `propext`, `Quot.sound` | [`RLN.Signal.segment_of_run`](../property_16/Intervals.lean#L37) |

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1608-L1615) · [resolved]

  Propositional extensionality lets the proof rewrite equivalent propositions.

  [`path_complete`](theorem_10.lean#L16) → [`accepted_iff`](../property_8/Binding.lean#L58) → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  Quotient soundness underlies function extensionality.

  [`path_complete`](theorem_10.lean#L16) → [`path_prefix`](../property_2/Merkle.lean#L33) → `List.foldl_append` → `List.foldlM_append` → [`funext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L578-L592) → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L844-L865) · [resolved]

  Classical decidability uses choice, including in generated arithmetic and logical proof terms.

  [`path_complete`](theorem_10.lean#L16) → [`path_prefix`](../property_2/Merkle.lean#L33) → [`leaf_output`](../property_2/Merkle.lean#L10) → `cancel_offset` → `cancel_offset._proof_1_1` → [`Classical.byContradiction`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L137-L139) → [`Classical.propDecidable`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L81-L88) → `Classical.choice`

</details>
