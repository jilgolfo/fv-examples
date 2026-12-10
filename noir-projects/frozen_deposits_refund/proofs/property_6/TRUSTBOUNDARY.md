# P6.1 · Frozen item membership

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#p-6)

## Claim

Each active deposit message is reconstructed for its original inbox index, its amount and salt, the one recipient, portal, chain, version and token. Its hash opens to the appropriate tree root in the frozen header.

## Checked declaration

- [item_root_binding](theorem_6.lean#L14)

## Case analysis

For each nonzero-amount slot the final item-tree compression equals the item root in the original frozen header, under the BN254 no-zero-divisors law. The leaf preimage, original index and all path levels from that leaf to the final two children are open. The field law is an explicit theorem hypothesis. Its provider is the BN254 field contract. [Field model](https://github.com/jilgolfo/acir-lean/blob/7c69f219ae69c395865fd2a0ed731f877591306f/AcirLib/Gadgets/Field.lean) D6, D7 · [Refund design](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md#L555) · [Entry tests](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/frozen_deposits_refund/src/main.nr#L441)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `item_root_binding` uses `propext`, `Quot.sound`.

</details>
