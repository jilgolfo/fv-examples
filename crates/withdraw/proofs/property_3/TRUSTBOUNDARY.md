# Trust boundary for withdraw P-shared.1 · Public recipient and address independence

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#combined)

## Claim

For every upper-accepted pair, any replacement field address admits a lower-accepted assignment with the same secret and commitment. This is a new public instance.

$`R^{\mathrm{upper}}((a,c),s)\Rightarrow\forall a^\prime\in F,\ R^{\mathrm{lower}}((a^\prime,c),s)`$

## Checked declaration

**Verified.** [`RLN.Withdraw.replace_address`](../property_3/theorem_3.lean#L13) takes arbitrary public and private vectors `v` and `w`. Its only hypothesis `h` is upper acceptance of the same pair. The replacement recipient `a` ranges over the entire field.

## Case analysis

[The accepted commitment](../property_2/theorem_2.lean#L12) depends only on the secret. For any new field address, [field completeness](../property_7/Extension.lean#L39-L47) constructs another accepted assignment for this secret and commitment. It works for zero or a value above 160 bits. This is a new public statement and supplies no operation on an existing proof or payout.

[Opcode equality and execution equivalence](../property_2/Block.lean#L42-L51) tie the proof to the [actual ABI relation](../../transpile_acir_lean/ABI.lean#L19-L32). The [source operation](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) uses the [Poseidon convention](../../specification/SPECIFICATION.md#32-poseidon) from decision D1.

## Circuit trust boundary

The theorem has no additional mathematical premise.

- **[Protocol use](../../specification/SPECIFICATION.md#12-external-verification-requirements)** · [unresolved]

  The payout verifier must check the exact field recipient, its canonical conversion under D2, the public commitment and the current registry state. No payout or registry implementation is in scope.

<details>
<summary>Compiler assumptions</summary>

- `A-BYTES`, `A-ENCODING`, `A-ABI` and `A-BACKEND` · [unresolved]

  [`replace_address`](../property_3/theorem_3.lean#L13) uses the [certified program](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary) and the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L14-L33). Source equivalence, the compatibility changes and backend correspondence matter when transferring this result. No compiler-generated axioms were found.

</details>

<details>
<summary>Lean standard assumptions</summary>

[Replay](../../../../AGENTS.md#replay) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). This agent review accepts the standard axioms used by the theorem. The following dependency paths show one route per axiom.

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1612) · [resolved]

  [`replace_address`](../property_3/theorem_3.lean#L13) → `commitment` → `accepted_iff` → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  [`replace_address`](../property_3/theorem_3.lean#L13) → `commitment` → `accepted_iff` → `RLN.Call.run` → `forall_congr` → `funext` → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L865) · [resolved]

  [`replace_address`](../property_3/theorem_3.lean#L13) → `commitment` → `commit` → … → `RLN.Poseidon.add_zero_field._proof_1_1` → `Classical.byContradiction` → `Classical.propDecidable` → `Classical.choice`

</details>
