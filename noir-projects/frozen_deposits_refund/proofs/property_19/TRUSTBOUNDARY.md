# Q9.1 · Returned nullifiers

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#q-9)

## Claim

Use each derived identifier in its designated public return position and bind those returns to the verifier vector.

## Checked declaration

No declaration proves a substantive part of this directional claim.

## Case analysis

The [accepted assignment](../satisfiability/theorem.lean) exercises one fallback refund of ten units. Its existence alone leaves the universal claim open. Construct all slot-aligned lower-side nullifier and return gates from the specified active items and padding on a common assignment. D9 · D6 · [Refund design](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md#L555) · [Portal input construction](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/l1-contracts/src/core/OxidePortal.sol#L270)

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
