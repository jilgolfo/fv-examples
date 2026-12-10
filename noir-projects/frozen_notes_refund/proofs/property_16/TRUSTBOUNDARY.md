# Q6.1 · Frozen item membership

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#q-6)

## Claim

Build each leaf preimage and evaluate its Merkle path to the very root used by the frozen-header proof.

## Checked declaration

No declaration proves a substantive part of this directional claim.

## Case analysis

The [accepted assignment](../satisfiability/theorem.lean) exercises one fallback refund of ten units. Its existence alone leaves the universal claim open. A lower-side witness must construct every active leaf and its indexed opening to the original header root. The final compression equality in P6.1 supplies an upper-side check. D6, D7, D12 · [Refund design](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md#L647) · [Entry tests](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/frozen_notes_refund/src/main.nr#L288)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. The audit covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

There is no credited declaration for this row.

</details>
