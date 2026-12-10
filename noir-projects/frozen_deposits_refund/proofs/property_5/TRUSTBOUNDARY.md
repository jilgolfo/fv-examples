# P5.1 · Batch representation

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#p-5)

## Claim

Active items are a nonempty prefix of positive amounts. Every remaining private slot is the SDK padding record and emits zero.

## Checked declaration

- [zero_padding_outputs](theorem_5.lean#L13)

## Case analysis

Every original slot with amount zero has public return zero at the same slot. The circuit checks each slot using its own amount. The SDK requires a nonempty prefix and standard padding. The missing implication is that every accepted private batch has that layout. There is no checked refutation. D8 · [Refund inputs](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/docs/sdk/refunds.md#L24-L58)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. The audit covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `zero_padding_outputs` uses `propext`, `Quot.sound`.

</details>
