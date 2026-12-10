# Q-shared.1 · Whole circuit

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

For every ideal assignment, one lower-side trace realizes all local constructions and returns the specified public vector.

## Checked declaration

- [common_amount_archive](theorem_20.lean#L11)

## Case analysis

For arbitrary in-range original amounts and archive positions, a single lower-side assignment satisfies the original public amount gate and the certified 30-bit archive selector and preserves the whole ABI. The local constructions and both credential branches need a common lower-side witness for every ideal ABI assignment. The independent ten-unit witness supplies one example. [Combined specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `common_amount_archive` uses `propext`, `Classical.choice`, `Quot.sound`.

</details>
