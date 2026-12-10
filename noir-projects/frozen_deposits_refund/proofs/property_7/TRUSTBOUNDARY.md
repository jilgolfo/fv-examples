# P7.1 · Frozen non-spend

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#p-7)

## Claim

Each active spend identifier is absent from the authenticated frozen nullifier tree. Its low-leaf opening and strict interval certify absence under the indexed-tree invariant.

## Checked declaration

- [predecessor_root_binding](theorem_7.lean#L14)

## Case analysis

For each nonzero-amount slot the final predecessor-tree compression equals the nullifier root in the original frozen header, under the BN254 no-zero-divisors law. A full proof must bind the predecessor preimage, position, path, strict interval and terminal-successor convention to the queried spend identifier. Interpreting that interval as global absence requires a well-formed indexed tree. The field law is an explicit theorem hypothesis. Its provider is the BN254 field contract. [Field model](https://github.com/jilgolfo/acir-lean/blob/7c69f219ae69c395865fd2a0ed731f877591306f/AcirLib/Gadgets/Field.lean) D10 · [Refund design](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md#L555)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `predecessor_root_binding` uses `propext`, `Quot.sound`.

</details>
