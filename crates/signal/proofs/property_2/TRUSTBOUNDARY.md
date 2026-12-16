# Trust boundary for signal P2.1 · Commitments and Merkle root

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#p-2)

## Claim

The soundness claim for `signal::main` uses the [`v001` translation](../../transpile_acir_lean/TRUSTBOUNDARY.md#case-analysis).

For every upper-accepted ABI pair, the root comes from the unary identity commitment, the full limit and all sixteen ordered pair hashes.

$`R^{\mathrm{upper}}(x,w)\Rightarrow r=r_{16},\ r_0=H_2(H_1(s),L)`$

## Case analysis

**Verified.** The full limit enters the rate leaf and every ordered path hash fixes the returned root, even for nonbinary direction fields.

The [leaf](../property_2/Merkle.lean#L10) uses the unary hash of wire 0 and the full limit in wire 1. At all 16 levels the [memory reads](../property_1/Selector.lean#L56-L81) choose complementary positions. [Selection](../property_1/Selector.lean#L90) swaps exactly when the supplied direction equals one. [Induction through all levels](../property_2/Merkle.lean#L24-L44) gives wire 38, including for nonbinary directions. A computed root alone establishes no link to an authorized registry.

[Opcode equality and execution equivalence](../property_8/Binding.lean#L55-L61) tie the proof to the [actual ABI relation](../../transpile_acir_lean/ABI.lean#L33-L50).

The [caller](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L24-L29) and [loop](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) implement the [two leaf hashes](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L85-L89) and [path ordering](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L28-L35). The [patch](../../patches/src/utils_patch.nr#L10-L24) preserves the order for each equality outcome.

### Checked evidence

[`RLN.Signal.root_sound`](../property_2/theorem_2.lean#L12) takes arbitrary public and private vectors `v` and `w`. Its only hypothesis `h` is upper acceptance of the same pair. No direction, width or order assumption narrows the input domain.

## Circuit trust boundary

No additional mathematical premise enters the checked implication. The following checks apply to protocol use. No implementation of the external components is in the selected tree.

- **Membership** · [unresolved]

  The registrar must set the [stake-backed limit](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/smart_contract.md#L35-L42) and maintain the [rate tree](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L51-L62). The verifier must authenticate the returned root against the allowed set and account for [revocation](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/smart_contract.md#L54-L56).

See the [integration requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) for the entry.

<details>
<summary>Compiler assumptions</summary>

No compiler-generated axiom occurs in the checked declarations. [`root_sound`](../property_2/theorem_2.lean#L12) concerns the [patched build](../../specification/SPECIFICATION.md#compatibility-patches). Transferring its result to the original source or a deployment requires the [correspondence checks](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary).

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
| `propext`, `Classical.choice`, `Quot.sound` | [`RLN.Signal.root_sound`](theorem_2.lean#L12)<br>[`RLN.Signal.root_output`](Merkle.lean#L44)<br>[`RLN.Signal.path_prefix`](Merkle.lean#L33)<br>[`RLN.Signal.branch_output`](Merkle.lean#L24)<br>[`RLN.Signal.pair_output`](Merkle.lean#L18)<br>[`RLN.Signal.leaf_output`](Merkle.lean#L10)<br>[`RLN.Signal.accepted_iff`](../property_8/Binding.lean#L58)<br>[`RLN.Signal.opcode_binding`](../property_8/Binding.lean#L55) |
| `propext` | [`RLN.Poseidon.unary_ordered`](../../../../shared_proof_support/poseidon/Ordered.lean#L8)<br>[`RLN.Poseidon.binary_ordered`](../../../../shared_proof_support/poseidon/Ordered.lean#L9)<br>[`RLN.Poseidon.identityBlock_ok`](../../../../shared_proof_support/poseidon/Unary.lean#L353)<br>[`RLN.Poseidon.leafBlock_ok`](../../../../shared_proof_support/poseidon/Leaf.lean#L333)<br>[`RLN.Poseidon.pairBlock_ok`](../../../../shared_proof_support/poseidon/Pair.lean#L334)<br>[`RLN.Poseidon.rootBlock_ok`](../../../../shared_proof_support/poseidon/Pair.lean#L341) |

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1608-L1615) · [resolved]

  Propositional extensionality lets the proof rewrite equivalent propositions.

  [`root_sound`](theorem_2.lean#L12) → [`accepted_iff`](../property_8/Binding.lean#L58) → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  Quotient soundness underlies function extensionality.

  [`root_sound`](theorem_2.lean#L12) → [`accepted_iff`](../property_8/Binding.lean#L58) → `code_run` → `levels_run` → `forall_congr` → [`funext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L578-L592) → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L844-L865) · [resolved]

  Classical decidability uses choice, including in generated arithmetic and logical proof terms.

  [`root_sound`](theorem_2.lean#L12) → [`accepted_iff`](../property_8/Binding.lean#L58) → `code_run` → `finish_run` → `combine_end` → `combine_end._proof_1_1` → `Lean.Grind.of_eq_eq_true` → [`Classical.propDecidable`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L81-L88) → `Classical.choice`

</details>
