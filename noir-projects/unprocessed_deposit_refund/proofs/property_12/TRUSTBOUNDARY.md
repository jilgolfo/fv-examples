# Q5.1 · Unabsorbed deposit

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#q-5)

## Claim

Use the full canonical index and cursor for the integer comparison, and compute the message digest from the same amount, portal, chain, token, index and recipient commitment.

## Checked declaration

- [realize_inbox_comparison](theorem_12.lean#L12)

## Case analysis

For every canonical eligible position and cursor, a lower-side extension of the ABI puts the original integers on the comparison operands and satisfies the comparison fragment with their exact nonnegative difference. The original inbox position and cursor, the reconstructed deposit digest and the comparison must have one compatible lower-side transcript at every canonical input. The comparison proof in P5.1 starts from an already accepted assignment. D7, D6 · [Refund design](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md#L465) · [Entry tests](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/unprocessed_deposit_refund/src/main.nr#L152)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `realize_inbox_comparison` uses `propext`, `Classical.choice`, `Quot.sound`.

</details>
