# P8.1 · Value conservation

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#p-8)

## Claim

The refund equals the integer sum of the active original amounts. Each summand is an unsigned 128-bit value. All partial sums fit.

## Checked declaration

- [value_conservation](theorem_8.lean#L18)
- [prefix_conservation](theorem_8.lean#L47)

## Case analysis

Acceptance implies exact integer conservation over every ABI slot and a 128-bit bound on every item and prefix sum. For any declared active count whose suffix amounts are zero, the total equals the sum over that exact prefix. The displayed ideal sum runs over the first n slots. Its identification with the active items for arbitrary accepted batches depends on the open prefix convention in P5.1. D11 · [Refund design](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md#L555)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `value_conservation` uses `propext`, `Classical.choice`, `Quot.sound`.
- `prefix_conservation` uses `propext`, `Classical.choice`, `Quot.sound`.

</details>
