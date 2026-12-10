# P1.1 · Refund amount width

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#p-1)

## Claim

The original public amount A fits in an unsigned 128-bit value.

## Checked declaration

- [amount_width](theorem_1.lean#L13)

## Case analysis

Every accepted public amount is strictly below 2^128. D1 · [Refund inputs](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/docs/sdk/refunds.md#L24-L58)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `amount_width` uses `propext`, `Classical.choice`, `Quot.sound`.

</details>
