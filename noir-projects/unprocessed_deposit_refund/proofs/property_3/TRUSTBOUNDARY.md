# P3.1 · Frozen tip

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#p-3)

## Claim

The header at its original block number b opens to the supplied frozen archive root F. Replacing it by zero on the same path gives the previous archive root stored in the header.

## Checked declaration

- [archive_index](theorem_3.lean#L13)
- [archive_header](theorem_3.lean#L27)
- [frozen_tip_openings](theorem_3.lean#L87)

## Case analysis

Both archive openings use the same 30 binary limbs and the same original sibling array. Those limbs reconstruct the original block number. The first opens the domain-separated hash of all 23 serialized header fields to the public frozen root. The zero leaf opens to the previous root stored in the same header. D3 · [Freeze checkpoint](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/docs/portal/freeze.md#L11-L29) · [Refund design](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md#L465)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `archive_index` uses `propext`, `Classical.choice`, `Quot.sound`.
- `archive_header` uses `propext`, `Quot.sound`.
- `frozen_tip_openings` uses `propext`, `Classical.choice`, `Quot.sound`.

</details>
