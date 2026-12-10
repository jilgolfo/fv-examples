# Q3.1 · Frozen tip

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#q-3)

## Claim

Use the hash of B and the same index bits and siblings in both archive folds.

## Checked declaration

- [realize_archive_position](theorem_13.lean#L11)

## Case analysis

For any in-range original block number, a lower-side assignment realizes the actual 30-bit decomposition used by both archive openings and preserves the entire ABI. A lower-side construction must populate both archive folds, all shared selection witnesses and the header hash from arbitrary valid original openings. The upper-side frozen-tip theorem verifies the reverse direction. D3 · [Freeze checkpoint](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/docs/portal/freeze.md#L11-L29) · [Refund design](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md#L647)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `realize_archive_position` uses `propext`, `Classical.choice`, `Quot.sound`.

</details>
