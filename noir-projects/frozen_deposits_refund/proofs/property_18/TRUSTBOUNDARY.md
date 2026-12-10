# Q8.1 · Value conservation

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#q-8)

## Claim

Start at zero and use checked partial sums in slot order, preserving the public total.

## Checked declaration

- [realize_subtotals](theorem_18.lean#L28)

## Case analysis

For every correctly bounded integer batch sum that equals the proposed public amount, one assignment to all subtotal, range and total-equality gates preserves every ABI coordinate, including returns. D11 · [Refund design](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md#L555)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `realize_subtotals` uses `propext`, `Classical.choice`, `Quot.sound`.

</details>
