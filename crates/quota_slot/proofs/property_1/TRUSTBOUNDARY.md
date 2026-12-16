# Trust boundary for quota_slot P1.1

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

For all v001 ABI assignments, slot membership requires $`R(x,w)\Rightarrow (b\lt a)`$. See the [requirement](../../specification/SPECIFICATION.md#p-1).

## Checked declaration

[claim1](theorem_1.lean#L11) is the checked refutation. It supplies fixed values without hypotheses.

## Case analysis

The upper bound includes the limit. Slot 3 succeeds for limit 3. Compare the [requirement](../../specification/SPECIFICATION.md#p-1) with [quota_slot main](../../src/main.nr#L2-L5) and the [unpatched translation](../../transpile_lampe/quota_slot-0.0.0/Extracted/Main.lean#L10). [endpoint](../property_1/Facts.lean#L11) and [first](../property_1/Facts.lean#L13) check both endpoints at limit 3. [inclusive](../property_1/Facts.lean#L15) proves only an inclusive upper bound. On valid inputs, [commonRange](../property_1/Facts.lean#L18) proves success exactly for nonzero slots. At limit zero the two circuit guards cannot both hold.

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| The upper bound includes the limit. Slot 3 succeeds for limit 3. | not in the circuit | [claim1](theorem_1.lean#L11) refutes this part | [quota_slot main](../../src/main.nr#L2-L5) | none found |

The exact [execution equivalence](../satisfiability/Execution.lean#L12) connects the entry guards and the assigned return to the generated call. The proof uses the single-entry scope at local revision `035ae05`.

## Circuit trust boundary

The verifier must bind public values in ABI order. Its implementation was unavailable. No additional checks are credited.

<details>
<summary>Compiler assumptions</summary>

[unresolved] Native evaluation enters through the [environment certificates](../../../shared_proof_support/NATIVE.md#environment) imported by [R](../satisfiability/Execution.lean#L9), the [BN254 certificate](../../../shared_proof_support/NATIVE.md#bn254) from [the field specialization](../../../shared_proof_support/satisfiability/Core.lean#L5). [unresolved] Transfer to the original circuit depends on [extraction and backend correspondence](../../transpile_lampe/TRUSTBOUNDARY.md).

</details>

<details>
<summary>Lean standard assumptions</summary>

[resolved] The agent review accepts `Classical.choice`, `Quot.sound`, `propext` for propositional equality and any imported classical or quotient reasoning in [the proof](theorem_1.lean#L11). The [kernel inventory](../../../../helper/global/kernel.json) gives the full set for `Ledger.quota_slot.claim1` and each supporting lemma. [Replay](../../../../helper/global/replay.py) checks these names transitively.

</details>
