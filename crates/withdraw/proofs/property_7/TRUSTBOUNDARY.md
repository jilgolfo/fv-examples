# Trust boundary for withdraw Q-shared.1 · Full completeness

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#combined)

## Claim

Every specification-valid pair has one compatible lower-side execution meeting every local obligation and returning the specified outputs.

$`S(x,w)\Rightarrow R^{\mathrm{lower}}(x,w)`$

## Checked declaration

**Verified.** [`RLN.Withdraw.withdrawal_complete`](../property_7/theorem_7.lean#L16) takes an arbitrary public vector `v`, private vector `w` and only the stated premise `h` of [`Ideal v w`](../property_4/Statement.lean#L9-L14). This means a canonical address under D2 and the specified unary commitment. The lower assignment has exactly those public and private values.

## Case analysis

[Both local promises](theorem_7.lean#L12-L15) hold on one assignment. [Construction and reassembly](Extension.lean#L8-L42) preserve the secret and recipient and realize the unary hash, covering all 330 equations. The stronger [field result](Extension.lean#L44) uses only the commitment equation and therefore includes the entire canonical domain.

[Opcode equality and execution equivalence](../property_2/Block.lean#L42-L51) tie the proof to the [actual ABI relation](../../transpile_acir_lean/ABI.lean#L19-L32). The [source operation](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) uses the [Poseidon convention](../../specification/SPECIFICATION.md#32-poseidon) from decision D1.

## Circuit trust boundary

The theorem has no additional mathematical premise.

- **[Protocol use](../../specification/SPECIFICATION.md#12-external-verification-requirements)** · [unresolved]

  The payout verifier must check the exact field recipient, its canonical conversion under D2, the public commitment and the current registry state. No payout or registry implementation is in scope.

<details>
<summary>Compiler assumptions</summary>

- `A-BYTES`, `A-ENCODING`, `A-ABI` and `A-BACKEND` · [unresolved]

  [`withdrawal_complete`](../property_7/theorem_7.lean#L16) uses the [certified program](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary) and the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L14-L33). Source equivalence, the compatibility changes and backend correspondence matter when transferring this result. No compiler-generated axioms were found.

</details>

<details>
<summary>Lean standard assumptions</summary>

[Replay](../../../../AGENTS.md#replay) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). This agent review accepts the standard axioms used by the theorem. The following dependency paths show one route per axiom.

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1612) · [resolved]

  [`withdrawal_complete`](../property_7/theorem_7.lean#L16) → `withdrawal_joint` → `construct` → `RLN.Call.builds` → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  [`withdrawal_complete`](../property_7/theorem_7.lean#L16) → `withdrawal_joint` → `construct` → `RLN.Call.builds` → `forall_congr` → `funext` → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L865) · [resolved]

  [`withdrawal_complete`](../property_7/theorem_7.lean#L16) → `withdrawal_joint` → `construct` → … → `RLN.Poseidon.add_zero_field._proof_1_1` → `Classical.byContradiction` → `Classical.propDecidable` → `Classical.choice`

</details>
