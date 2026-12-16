# Trust boundary for withdraw Q2.1 · Identity commitment

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#q-2)

## Claim

For every specification-valid ABI pair, construct a lower-accepted extension. Execute the unary hash on the secret and return the specified commitment for any permitted address.

$`S(x,w)\Rightarrow\exists t,\ \mathrm{Run}^{\mathrm{lower}}(x,w,t)\land Q_2(x,w,t)`$\n\n$`t_0=s,\ t_2=c=H_1(s)`$

## Checked declaration

**Verified.** [`RLN.Withdraw.commitment_complete`](../property_6/theorem_6.lean#L12) takes an arbitrary public vector `v`, private vector `w` and only the stated premise `h` of [`Ideal v w`](../property_4/Statement.lean#L9-L14). This means a canonical address under D2 and the specified unary commitment. The lower assignment has exactly those public and private values.

## Case analysis

[Q2](../property_7/Extension.lean#L10-L11) requires the full block and both endpoint wires. [Construction](../property_7/Extension.lean#L19-L29) uses the specified commitment equation for the last wire. The same assignment carries the original recipient, with no further range or nonzero requirement.

[Opcode equality and execution equivalence](../property_2/Block.lean#L42-L51) tie the proof to the [actual ABI relation](../../transpile_acir_lean/ABI.lean#L19-L32). The [source operation](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) uses the [Poseidon convention](../../specification/SPECIFICATION.md#32-poseidon) from decision D1.

## Circuit trust boundary

The theorem has no additional mathematical premise.

- **[Protocol use](../../specification/SPECIFICATION.md#12-external-verification-requirements)** · [unresolved]

  The payout verifier must check the exact field recipient, its canonical conversion under D2, the public commitment and the current registry state. No payout or registry implementation is in scope.

<details>
<summary>Compiler assumptions</summary>

- `A-BYTES`, `A-ENCODING`, `A-ABI` and `A-BACKEND` · [unresolved]

  [`commitment_complete`](../property_6/theorem_6.lean#L12) uses the [certified program](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary) and the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L14-L33). Source equivalence, the compatibility changes and backend correspondence matter when transferring this result. No compiler-generated axioms were found.

</details>

<details>
<summary>Lean standard assumptions</summary>

[Replay](../../../../AGENTS.md#replay) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). This agent review accepts the standard axioms used by the theorem. The following dependency paths show one route per axiom.

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1612) · [resolved]

  [`commitment_complete`](../property_6/theorem_6.lean#L12) → `realize` → `construct` → `RLN.Call.builds` → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  [`commitment_complete`](../property_6/theorem_6.lean#L12) → `realize` → `construct` → `RLN.Call.builds` → `forall_congr` → `funext` → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L865) · [resolved]

  [`commitment_complete`](../property_6/theorem_6.lean#L12) → `Q2` → `commit` → … → `RLN.Poseidon.add_zero_field._proof_1_1` → `Classical.byContradiction` → `Classical.propDecidable` → `Classical.choice`

</details>
