# P4.1 · Owner and migration authorization

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#p-4)

## Claim

The account address opens under the single supplied public key bundle and instance. The selected credential authorizes the migration commitment, and the master nullifier hiding key opens the matching public key hash.

## Checked declaration

- [migration_digest](theorem_4.lean#L13)
- [master_key_binding](theorem_4.lean#L20)

## Case analysis

The credential challenge binds the ABI executor and payload digest with the Oxide migration domain. The committed master public key also equals the hash of the Grumpkin generator multiplication when both original scalar limbs fit in 128 bits. The scalar-limb hypotheses are explicit. Account-address derivation and the credential-specific authorization transcript, including the passkey and fallback branches, remain open. D4, D5 · [Migration signature](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md#L427-L447) · [Authorization tests](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/refund_lib/src/migration_signature.nr#L255-L410) · [Assertion tests](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/oxide_lib/src/webauthn.nr#L161-L270)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `migration_digest` uses `propext`, `Quot.sound`.
- `master_key_binding` uses `propext`, `Classical.choice`, `Quot.sound`.

</details>
