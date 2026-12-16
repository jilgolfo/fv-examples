# Trust boundary for note_pair Q-shared.1

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

For all v001 ABI assignments, joint execution requires $`S(x,w)\Rightarrow R(x,w)`$. See the [requirement](../../specification/SPECIFICATION.md#q-2).

## Checked declaration

[claim6](theorem_6.lean#L11) is the checked refutation. It supplies fixed values without hypotheses.

## Case analysis

Strict order rejects distinct notes 5 and 3 with total 8. Compare the [requirement](../../specification/SPECIFICATION.md#q-2) with [note_pair main](../../src/main.nr#L2-L5) and the [unpatched translation](../../transpile_lampe/note_pair-0.0.0/Extracted/Main.lean#L10). [ordered](../property_1/Facts.lean#L9) proves both distinctness and the sum. Valid supplied notes succeed exactly in increasing order. [descending](../property_1/Facts.lean#L15) rules out every execution for (5, 3, 8). Swapping the arguments preserves the public total and changes the private assignment.

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| Merged total | proved | [claim5](../property_5/theorem_5.lean#L11) | [note_pair main](../../src/main.nr#L2-L5) | not needed |
| Strict order rejects distinct notes 5 and 3 with total 8. | not in the circuit | [claim6](theorem_6.lean#L11) refutes this part | [note_pair main](../../src/main.nr#L2-L5) | none found |

The exact [execution equivalence](../satisfiability/Execution.lean#L12) connects the entry guards and the assigned return to the generated call. The proof uses the single-entry scope at local revision `035ae05`.

## Circuit trust boundary

The verifier must bind public values in ABI order. Its implementation was unavailable. No additional checks are credited.

<details>
<summary>Compiler assumptions</summary>

[unresolved] Native evaluation enters through the [environment certificates](../../../shared_proof_support/NATIVE.md#environment) imported by [R](../satisfiability/Execution.lean#L9), the [BN254 certificate](../../../shared_proof_support/NATIVE.md#bn254) from [the field specialization](../../../shared_proof_support/satisfiability/Core.lean#L5). [unresolved] Transfer to the original circuit depends on [extraction and backend correspondence](../../transpile_lampe/TRUSTBOUNDARY.md).

</details>

<details>
<summary>Lean standard assumptions</summary>

[resolved] The agent review accepts `Classical.choice`, `Quot.sound`, `propext` for propositional equality and any imported classical or quotient reasoning in [the proof](theorem_6.lean#L11). The [kernel inventory](../../../../helper/global/kernel.json) gives the full set for `Ledger.note_pair.claim6` and each supporting lemma. [Replay](../../../../helper/global/replay.py) checks these names transitively.

</details>
