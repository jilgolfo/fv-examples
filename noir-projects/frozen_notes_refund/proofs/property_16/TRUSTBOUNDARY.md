# Q6.1 · Frozen item membership

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#q-6)

## Claim

Build each leaf preimage and evaluate its Merkle path to the very root used by the frozen-header proof.

## Checked declaration

- [realize_item_root](theorem_16.lean#L36)

## Case analysis

For each slot, the final compression of any prescribed item opening can realize the frozen item root on the lower side while preserving all ABI coordinates and both children. A lower-side witness must construct every active leaf and its indexed opening to the original header root. The final compression equality in P6.1 supplies an upper-side check. D6, D7, D12 · [Refund design](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md#L647) · [Entry tests](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/frozen_notes_refund/src/main.nr#L288)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `realize_item_root` uses `propext`, `Classical.choice`, `Quot.sound`.

</details>
