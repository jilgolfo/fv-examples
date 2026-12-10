# Q7.1 · Frozen non-spend

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#q-7)

## Claim

Compute the siloed nullifier, hash the predecessor and authenticate its position, terminal flag and comparison bounds.

## Checked declaration

- [realize_predecessor_root](theorem_17.lean#L36)

## Case analysis

For each slot, the final compression of a prescribed predecessor opening can realize the frozen nullifier root on the lower side while preserving the original ABI and both children. The lower-side witness must simultaneously realize every predecessor opening, ordering comparison, terminal case and activity guard for the same nullifier. D10 · [Refund design](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md#L647)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `realize_predecessor_root` uses `propext`, `Classical.choice`, `Quot.sound`.

</details>
