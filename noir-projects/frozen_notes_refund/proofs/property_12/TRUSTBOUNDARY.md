# Q2.1 · Executor and ABI representation

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#q-2)

## Claim

Use the same canonical field elements, bit decompositions and nonzero inverse for E throughout the trace.

## Checked declaration

- [realize_original_widths](theorem_12.lean#L8)

## Case analysis

Every correctly bounded ABI operand in the certified initial validation block has a binary expansion and satisfies its actual lower-side range gate on the fixed assignment. The remaining encoder fields and a common nonzero-inverse witness for the executor remain open. D1, D2, D7 · [Portal input construction](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/l1-contracts/src/core/OxidePortal.sol#L217)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `realize_original_widths` uses `propext`, `Classical.choice`, `Quot.sound`.

</details>
