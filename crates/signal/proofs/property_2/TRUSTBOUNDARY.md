# Trust boundary for signal P2.1 · Commitments and Merkle root

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#p-2)

## Claim

For every upper-accepted ABI pair, the root comes from the unary identity commitment, the full limit and all sixteen ordered pair hashes.

$`R^{\mathrm{upper}}(x,w)\Rightarrow r=r_{16},\ r_0=H_2(H_1(s),L)`$

## Checked declaration

**Verified.** [`RLN.Signal.root_sound`](../property_2/theorem_2.lean#L12) takes arbitrary public and private vectors `v` and `w`. Its only hypothesis `h` is upper acceptance of the same pair. No direction, width or order assumption narrows the input domain.

## Case analysis

The [leaf](../property_2/Merkle.lean#L10) uses the unary hash of wire 0 and the full limit in wire 1. At all 16 levels the [memory reads](../property_1/Selector.lean#L56-L81) choose complementary positions. [Selection](../property_1/Selector.lean#L90) swaps exactly when the supplied direction equals one. [Induction through all levels](../property_2/Merkle.lean#L24-L44) gives wire 38, including for nonbinary directions. A computed root alone establishes no link to an authorized registry.

[Opcode equality and execution equivalence](../property_8/Binding.lean#L55-L61) tie the proof to the [actual ABI relation](../../transpile_acir_lean/ABI.lean#L33-L50). The [source operation](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) uses the [Poseidon convention](../../specification/SPECIFICATION.md#32-poseidon) from decision D1.

## Circuit trust boundary

The theorem has no additional mathematical premise.

- **[Protocol use](../../specification/SPECIFICATION.md#12-external-verification-requirements)** · [unresolved]

  The application must authenticate the root, bind the message and context to the public pair and apply its nullifier policy. No caller or verifier evidence is in scope. These checks cannot substitute for binding the original private counter values to their domains.

<details>
<summary>Compiler assumptions</summary>

- `A-BYTES`, `A-ENCODING`, `A-ABI` and `A-BACKEND` · [unresolved]

  [`root_sound`](../property_2/theorem_2.lean#L12) uses the [certified program](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary) and the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L14-L33). Source equivalence, the compatibility changes and backend correspondence matter when transferring this result. No compiler-generated axioms were found.

</details>

<details>
<summary>Lean standard assumptions</summary>

[Replay](../../../../AGENTS.md#replay) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). This agent review accepts the standard axioms used by the theorem. The following dependency paths show one route per axiom.

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1612) · [resolved]

  [`root_sound`](../property_2/theorem_2.lean#L12) → `accepted_iff` → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  [`root_sound`](../property_2/theorem_2.lean#L12) → `accepted_iff` → `code_run` → `levels_run` → `forall_congr` → `funext` → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L865) · [resolved]

  [`root_sound`](../property_2/theorem_2.lean#L12) → `accepted_iff` → `code_run` → … → `combine_end._proof_1_1` → `Lean.Grind.of_eq_eq_true` → `Classical.propDecidable` → `Classical.choice`

</details>
