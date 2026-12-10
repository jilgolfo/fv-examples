# P2.1 · Executor and ABI representation

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#p-2)

## Claim

The executor E is nonzero and fits in 160 bits. Integer, byte, Boolean and address components have their declared canonical widths. Archive and item indices refer to positions in their respective trees.

## Checked declaration

- [executor_nonzero](theorem_2.lean#L13)
- [initial_width_gates](theorem_2.lean#L36)
- [original_widths](theorem_2.lean#L42)

## Case analysis

The public executor is nonzero. Every original operand of the initial range-check block has its specified width, including the credential byte groups and the Boolean signing-mode flag. The 160-bit executor bound and the remaining address, index and scalar encoding clauses are open. Public address construction at the portal and private ABI enforcement are separate obligations. D1, D2, D7 · [Portal input construction](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/l1-contracts/src/core/OxidePortal.sol#L270)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `executor_nonzero` uses `propext`, `Quot.sound`.
- `initial_width_gates` uses `propext`.
- `original_widths` uses `propext`, `Classical.choice`, `Quot.sound`.

</details>
