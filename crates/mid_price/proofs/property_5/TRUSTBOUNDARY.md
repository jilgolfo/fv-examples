# Trust boundary for mid_price Q2.1

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

For all v001 ABI assignments, parity requires $`S(x,w)\Rightarrow (2c+d=a+b)`$. See the [requirement](../../specification/SPECIFICATION.md#q-2).

## Checked declaration

[claim5](theorem_5.lean#L11) is the verified implication. It uses the specified valid assignment, including any displayed guard.

## Case analysis

Compare the [requirement](../../specification/SPECIFICATION.md#q-2) with [mid_price main](../../src/main.nr#L2-L4) and the [unpatched translation](../../transpile_lampe/mid_price-0.0.0/Extracted/Main.lean#L10). [exactMid](../property_1/Facts.lean#L10) proves both midpoint and parity, with acceptance exactly when the specified sum also fits in u64. In [validOverflow](../property_1/Facts.lean#L26) both inputs and the midpoint are 2⁶³ and odd is false. The sum is 2⁶⁴, so no successful run exists for these valid values.

The exact [execution equivalence](../satisfiability/Execution.lean#L12) connects the entry guards and the assigned return to the generated call. The proof uses the single-entry scope at local revision `035ae05`.

## Circuit trust boundary

The verifier must bind public values in ABI order. Its implementation was unavailable. No additional checks are credited.

<details>
<summary>Compiler assumptions</summary>

No native compiler axioms were found. [unresolved] Transfer to the original circuit depends on [extraction and backend correspondence](../../transpile_lampe/TRUSTBOUNDARY.md).

</details>

<details>
<summary>Lean standard assumptions</summary>

[resolved] The agent review accepts `propext` for propositional equality and any imported classical or quotient reasoning in [the proof](theorem_5.lean#L11). The [kernel inventory](../../../../helper/global/kernel.json) gives the full set for `Ledger.mid_price.claim5` and each supporting lemma. [Replay](../../../../helper/global/replay.py) checks these names transitively.

</details>
