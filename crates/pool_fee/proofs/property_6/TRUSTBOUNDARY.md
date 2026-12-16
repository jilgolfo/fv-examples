# Trust boundary for pool_fee Q2.1

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

For all v001 ABI assignments, whole fee requires $`S(x,w)\Rightarrow ([a][b]=[c][10000]+[d])`$. See the [requirement](../../specification/SPECIFICATION.md#q-2).

## Checked declaration

[claim6](theorem_6.lean#L11) is the verified implication. It uses the specified valid assignment, including any displayed guard.

## Case analysis

Compare the [requirement](../../specification/SPECIFICATION.md#q-2) with [pool_fee main](../../src/main.nr#L2-L6) and the [unpatched translation](../../transpile_lampe/pool_fee-0.0.0/Extracted/Main.lean#L10). [noWrap](../property_1/Facts.lean#L10) bounds both integer expressions below the field prime. [exactFee](../property_1/Facts.lean#L23) recovers the Euclidean quotient and remainder and proves the converse. Floor rounding and the exact helper are agent interpretations D1 and D2.

The exact [execution equivalence](../satisfiability/Execution.lean#L12) connects the entry guards and the assigned return to the generated call. The proof uses the single-entry scope at local revision `035ae05`.

## Circuit trust boundary

The verifier must bind public values in ABI order. Its implementation was unavailable. No additional checks are credited.

<details>
<summary>Compiler assumptions</summary>

[unresolved] Native evaluation enters through the [environment certificates](../../../shared_proof_support/NATIVE.md#environment) imported by [R](../satisfiability/Execution.lean#L9), the [BN254 certificate](../../../shared_proof_support/NATIVE.md#bn254) from [the field specialization](../../../shared_proof_support/satisfiability/Core.lean#L5). [unresolved] Transfer to the original circuit depends on [extraction and backend correspondence](../../transpile_lampe/TRUSTBOUNDARY.md).

</details>

<details>
<summary>Lean standard assumptions</summary>

[resolved] The agent review accepts `Classical.choice`, `Quot.sound`, `propext` for propositional equality and any imported classical or quotient reasoning in [the proof](theorem_6.lean#L11). The [kernel inventory](../../../../helper/global/kernel.json) gives the full set for `Ledger.pool_fee.claim6` and each supporting lemma. [Replay](../../../../helper/global/replay.py) checks these names transitively.

</details>
