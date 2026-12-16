# Trust boundary for note_pair P-shared.1

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

For all v001 ABI assignments, joint guarantee requires $`R(x,w)\Rightarrow S(x,w)`$. See the [requirement](../../specification/SPECIFICATION.md#p-2).

## Checked declaration

[claim3](theorem_3.lean#L11) is the verified implication. It uses acceptance and any displayed branch guard.

## Case analysis

Compare the [requirement](../../specification/SPECIFICATION.md#p-2) with [note_pair main](../../src/main.nr#L2-L5) and the [unpatched translation](../../transpile_lampe/note_pair-0.0.0/Extracted/Main.lean#L10). [ordered](../property_1/Facts.lean#L9) proves both distinctness and the sum. Valid supplied notes succeed exactly in increasing order. [descending](../property_1/Facts.lean#L15) rules out every execution for (5, 3, 8). Swapping the arguments preserves the public total and changes the private assignment.

The exact [execution equivalence](../satisfiability/Execution.lean#L12) connects the entry guards and the assigned return to the generated call. The proof uses the single-entry scope at local revision `035ae05`.

## Circuit trust boundary

The verifier must bind public values in ABI order. Its implementation was unavailable. No additional checks are credited.

<details>
<summary>Compiler assumptions</summary>

[unresolved] Native evaluation enters through the [environment certificates](../../../shared_proof_support/NATIVE.md#environment) imported by [R](../satisfiability/Execution.lean#L9), the [BN254 certificate](../../../shared_proof_support/NATIVE.md#bn254) from [the field specialization](../../../shared_proof_support/satisfiability/Core.lean#L5). [unresolved] Transfer to the original circuit depends on [extraction and backend correspondence](../../transpile_lampe/TRUSTBOUNDARY.md).

</details>

<details>
<summary>Lean standard assumptions</summary>

[resolved] The agent review accepts `Classical.choice`, `Quot.sound`, `propext` for propositional equality and any imported classical or quotient reasoning in [the proof](theorem_3.lean#L11). The [kernel inventory](../../../../helper/global/kernel.json) gives the full set for `Ledger.note_pair.claim3` and each supporting lemma. [Replay](../../../../helper/global/replay.py) checks these names transitively.

</details>
