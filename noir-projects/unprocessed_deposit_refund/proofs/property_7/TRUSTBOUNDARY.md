# P-shared.1 · Whole circuit

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

Together all ideal clauses follow for every upper-side assignment.

## Checked declaration

- [checked_together](theorem_7.lean#L15)

## Case analysis

One accepted ABI assignment simultaneously satisfies the public amount width, nonzero executor, both archive openings and the single-return nullifier derivation. Whole-circuit soundness additionally needs all open conjuncts in the preceding rows. [Combined specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `checked_together` uses `propext`, `Classical.choice`, `Quot.sound`.

</details>
