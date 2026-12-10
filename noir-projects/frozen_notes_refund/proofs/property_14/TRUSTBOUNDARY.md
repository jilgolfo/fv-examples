# Q4.1 · Owner and migration authorization

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#q-4)

## Claim

Use the mode-specific verification transcript, the same key bundle and the same commitment in the address, signature and nullifier computations.

## Checked declaration

- [realize_migration_digest](theorem_14.lean#L14)

## Case analysis

Every executor and payload admit a lower-side assignment to the migration hash, its tag and its IV while preserving all ABI operands and returns. The owner opening, selected signature transcript and consistency with the nullifier-key computation on one assignment remain open. D4, D5 · [Migration signature](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md#L427-L447) · [Authorization tests](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/refund_lib/src/migration_signature.nr#L255-L410) · [Assertion tests](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/oxide_lib/src/webauthn.nr#L161-L270)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `realize_migration_digest` uses `propext`.

</details>
