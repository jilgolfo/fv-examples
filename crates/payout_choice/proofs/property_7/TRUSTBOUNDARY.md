# Trust boundary for payout_choice Q3.1

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

For all v001 ABI assignments, second offer requires $`S(x,w)\Rightarrow (d=1\Rightarrow c=a+d(b-a))`$. See the [requirement](../../specification/SPECIFICATION.md#q-3).

## Checked declaration

[claim7](theorem_7.lean#L11) is the verified implication. It uses the specified valid assignment, including any displayed guard.

## Case analysis

Compare the [requirement](../../specification/SPECIFICATION.md#q-3) with [payout_choice main](../../src/main.nr#L2-L4) and the [unpatched translation](../../transpile_lampe/payout_choice-0.0.0/Extracted/Main.lean#L10). [branches](../property_1/Facts.lean#L15) proves both guarded payouts. The field expression leaves the original selector unrestricted. [third](../property_1/Facts.lean#L20) establishes acceptance of (5, 9, 2, 13) and excludes every binary opening for this public payout. [pay](../property_1/Facts.lean#L28) covers all valid selectors.

The exact [execution equivalence](../satisfiability/Execution.lean#L12) connects the entry guards and the assigned return to the generated call. The proof uses the single-entry scope at local revision `035ae05`.

## Circuit trust boundary

The verifier must bind public values in ABI order. Its implementation was unavailable. A verifier could check whether chosen is an offer. This would still leave the private selector unbound.

<details>
<summary>Compiler assumptions</summary>

[unresolved] Native evaluation enters through the [environment certificates](../../../shared_proof_support/NATIVE.md#environment) imported by [R](../satisfiability/Execution.lean#L9), the [BN254 certificate](../../../shared_proof_support/NATIVE.md#bn254) from [the field specialization](../../../shared_proof_support/satisfiability/Core.lean#L5). [unresolved] Transfer to the original circuit depends on [extraction and backend correspondence](../../transpile_lampe/TRUSTBOUNDARY.md).

</details>

<details>
<summary>Lean standard assumptions</summary>

[resolved] The agent review accepts `Classical.choice`, `Quot.sound`, `propext` for propositional equality and any imported classical or quotient reasoning in [the proof](theorem_7.lean#L11). The [kernel inventory](../../../../helper/global/kernel.json) gives the full set for `Ledger.payout_choice.claim7` and each supporting lemma. [Replay](../../../../helper/global/replay.py) checks these names transitively.

</details>
