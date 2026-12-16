# Trust boundary for mid_price P1.1

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

For all v001 ABI assignments, rounded midpoint requires $`R(x,w)\Rightarrow (c=\lfloor (a+b)/2\rfloor)`$. See the [requirement](../../specification/SPECIFICATION.md#p-1).

## Checked declaration

[claim1](theorem_1.lean#L11) is the verified implication. It uses acceptance and any displayed branch guard.

## Case analysis

Compare the [requirement](../../specification/SPECIFICATION.md#p-1) with [mid_price main](../../src/main.nr#L2-L4) and the [unpatched translation](../../transpile_lampe/mid_price-0.0.0/Extracted/Main.lean#L10). [exactMid](../property_1/Facts.lean#L10) proves both midpoint and parity, with acceptance exactly when the specified sum also fits in u64. In [validOverflow](../property_1/Facts.lean#L26) both inputs and the midpoint are 2⁶³ and odd is false. The sum is 2⁶⁴, so no successful run exists for these valid values.

The exact [execution equivalence](../satisfiability/Execution.lean#L12) connects the entry guards and the assigned return to the generated call. The proof uses the single-entry scope at local revision `035ae05`.

## Circuit trust boundary

The verifier must bind public values in ABI order. Its implementation was unavailable. No additional checks are credited.

<details>
<summary>Compiler assumptions</summary>

[unresolved] Native evaluation enters through the [environment certificates](../../../shared_proof_support/NATIVE.md#environment) imported by [R](../satisfiability/Execution.lean#L9), the [BN254 certificate](../../../shared_proof_support/NATIVE.md#bn254) from [the field specialization](../../../shared_proof_support/satisfiability/Core.lean#L5). [unresolved] Transfer to the original circuit depends on [extraction and backend correspondence](../../transpile_lampe/TRUSTBOUNDARY.md).

</details>

<details>
<summary>Lean standard assumptions</summary>

[resolved] The agent review accepts `Classical.choice`, `Quot.sound`, `propext` for propositional equality and any imported classical or quotient reasoning in [the proof](theorem_1.lean#L11). The [kernel inventory](../../../../helper/global/kernel.json) gives the full set for `Ledger.mid_price.claim1` and each supporting lemma. [Replay](../../../../helper/global/replay.py) checks these names transitively.

</details>
