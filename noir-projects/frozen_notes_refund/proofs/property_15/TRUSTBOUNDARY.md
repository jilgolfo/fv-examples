# Q5.1 · Batch representation

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#q-5)

## Claim

Set each activity bit from its input amount, enable checks on the active prefix, and select zero for other outputs.

## Checked declaration

- [realize_padding_slot](theorem_15.lean#L36)

## Case analysis

For every individual zero-amount slot with its prescribed zero return, a lower-side assignment preserves the ABI and satisfies the certified activity, mask and output gates for that slot. Construct the guard, inverse and public selection at every slot from the canonical prefix. The checked padding theorem starts from acceptance. D8 · [Refund inputs](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/docs/sdk/refunds.md#L24-L58)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `realize_padding_slot` uses `propext`, `Quot.sound`.

</details>
