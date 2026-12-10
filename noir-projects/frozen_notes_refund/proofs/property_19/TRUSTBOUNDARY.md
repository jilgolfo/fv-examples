# Q9.1 · Returned nullifiers

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#q-9)

## Claim

Use each derived identifier in its designated public return position and bind those returns to the verifier vector.

## Checked declaration

- [realize_return_selections](theorem_19.lean#L18)

## Case analysis

Given the intermediate item digests and their prescribed public returns, one assignment to all masks realizes every certified return selection simultaneously. It preserves the ABI and all the supplied digest coordinates. Construct all slot-aligned lower-side nullifier and return gates from the specified active items and padding on a common assignment. D9 · D6 · [Refund design](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md#L647) · [Portal input construction](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/l1-contracts/src/core/OxidePortal.sol#L217)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `realize_return_selections` uses `propext`, `Quot.sound`.

</details>
