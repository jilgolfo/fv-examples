# Q7.1 · Frozen non-spend

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#q-7)

## Claim

Compute the siloed nullifier, hash the predecessor and authenticate its position, terminal flag and comparison bounds.

## Checked declaration

No declaration proves a substantive part of this directional claim.

## Case analysis

The [accepted assignment](../satisfiability/theorem.lean) exercises one fallback refund of ten units. Its existence alone leaves the universal claim open. The lower-side witness must simultaneously realize every predecessor opening, ordering comparison, terminal case and activity guard for the same nullifier. D10 · [Refund design](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md#L555)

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
