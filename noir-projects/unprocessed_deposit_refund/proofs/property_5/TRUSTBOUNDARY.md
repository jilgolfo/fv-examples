# P5.1 · Unabsorbed deposit

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#p-5)

## Claim

For the original message index j and frozen inbox cursor c, the message position is at or beyond the cursor. The public hash m matches the reconstructed deposit.

## Checked declaration

- [canonical_inbox_comparison](theorem_5.lean#L64)

## Case analysis

With the ideal bounds on the original inbox index and frozen cursor, every accepted refund satisfies the natural-number comparison on those operands. Enforcement of both original bounds and reconstruction of the public deposit digest remain open. The entry compares two casts. The portal also binds the deposit record. D7, D6 · [Refund design](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md#L465) · [Entry tests](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/unprocessed_deposit_refund/src/main.nr#L152)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `canonical_inbox_comparison` uses `propext`, `Classical.choice`, `Quot.sound`.

</details>
