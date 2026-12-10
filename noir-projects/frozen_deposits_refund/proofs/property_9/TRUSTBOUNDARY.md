# P9.1 · Returned nullifiers

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#p-9)

## Claim

Return the token-siloed spend identifier of each active item in its original slot. Each real result is nonzero and distinct from other active results.

## Checked declaration

- [selected_nullifiers](theorem_9.lean#L14)

## Case analysis

Each zero-amount slot returns zero. With the BN254 no-zero-divisors law, each nonzero-amount slot returns the token-siloed hash of its corresponding intermediate inner nullifier. The full inner derivation, pairwise distinctness and the nonzero condition for active outputs are open. Portal consumption is a separate state transition. The field law is an explicit theorem hypothesis. Its provider is the BN254 field contract. [Field model](https://github.com/jilgolfo/acir-lean/blob/7c69f219ae69c395865fd2a0ed731f877591306f/AcirLib/Gadgets/Field.lean) D9 · D6 · [Refund design](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md#L555) · [Portal input construction](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/l1-contracts/src/core/OxidePortal.sol#L270)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `selected_nullifiers` uses `propext`, `Quot.sound`.

</details>
