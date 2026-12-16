# Trust boundary for withdraw P2.1 · Identity commitment

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#p-2)

## Claim

For every upper-accepted ABI pair, the returned identity commitment is the unary Poseidon hash of the supplied secret, independent of the address.

$`R^{\mathrm{upper}}(x,w)\Rightarrow c=H_1(s)`$

## Checked declaration

**Verified.** [`RLN.Withdraw.commitment`](../property_2/theorem_2.lean#L12) takes arbitrary public and private vectors `v` and `w`. Its only hypothesis `h` is upper acceptance of the same pair. There is no recipient restriction.

## Case analysis

The [unary block](Block.lean#L40-L51) fixes wire 2 to the Poseidon hash of wire 0. No address enters that calculation. The equation applies even at recipients above the canonical bound. [Replacement](../property_3/theorem_3.lean#L13) proves the stronger independence statement with a fresh execution.

[Opcode equality and execution equivalence](../property_2/Block.lean#L42-L51) tie the proof to the [actual ABI relation](../../transpile_acir_lean/ABI.lean#L19-L32). The [source operation](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) uses the [Poseidon convention](../../specification/SPECIFICATION.md#32-poseidon) from decision D1.

## Circuit trust boundary

The theorem has no additional mathematical premise.

- **[Protocol use](../../specification/SPECIFICATION.md#12-external-verification-requirements)** · [unresolved]

  The payout verifier must check the exact field recipient, its canonical conversion under D2, the public commitment and the current registry state. No payout or registry implementation is in scope.

<details>
<summary>Compiler assumptions</summary>

- `A-BYTES`, `A-ENCODING`, `A-ABI` and `A-BACKEND` · [unresolved]

  [`commitment`](../property_2/theorem_2.lean#L12) uses the [certified program](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary) and the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L14-L33). Source equivalence, the compatibility changes and backend correspondence matter when transferring this result. No compiler-generated axioms were found.

</details>

<details>
<summary>Lean standard assumptions</summary>

[Replay](../../../../AGENTS.md#replay) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). This agent review accepts the standard axioms used by the theorem. The following dependency paths show one route per axiom.

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1612) · [resolved]

  [`commitment`](../property_2/theorem_2.lean#L12) → `accepted_iff` → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  [`commitment`](../property_2/theorem_2.lean#L12) → `accepted_iff` → `RLN.Call.run` → `forall_congr` → `funext` → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L865) · [resolved]

  [`commitment`](../property_2/theorem_2.lean#L12) → `commit` → `RLN.Poseidon.commitHash` → … → `RLN.Poseidon.add_zero_field._proof_1_1` → `Classical.byContradiction` → `Classical.propDecidable` → `Classical.choice`

</details>
