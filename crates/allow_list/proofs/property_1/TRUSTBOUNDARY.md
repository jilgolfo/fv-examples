# Trust boundary for allow_list P1.1

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

For all v001 ABI assignments, membership requires $`R(x,w)\Rightarrow (\exists i\in\{0,1,2,3\},\ a_i=b)`$. See the [requirement](../../specification/SPECIFICATION.md#p-1).

## Checked declaration

[claim1](theorem_1.lean#L11) is the verified implication. It uses acceptance and any displayed branch guard.

## Case analysis

Compare the [requirement](../../specification/SPECIFICATION.md#p-1) with [allow_list main](../../src/main.nr#L2-L16) and the [unpatched translation](../../transpile_lampe/allow_list-0.0.0/Extracted/Main.lean#L10). The index is an internal choice. The assertion checks its bounds and equality with the private item. [fourth](../property_1/Facts.lean#L15) shows that 44 in [11,22,33,44] can be witnessed by index 3. A separate three-iteration model of the [source helper](../../src/main.nr#L8-L16) selects 0 in that case. The generator can fail even though the constraints admit a witness.

The exact [execution equivalence](../satisfiability/Execution.lean#L12) connects the entry guards and the assigned return to the generated call. The proof uses the single-entry scope at local revision `035ae05`.

## Circuit trust boundary

The verifier must bind public values in ABI order. Its implementation was unavailable. A witness generator needs to find a matching index, including 3. The separate search model has no proved correspondence to compiled witness generation.

<details>
<summary>Compiler assumptions</summary>

[unresolved] Native evaluation enters through the [environment certificates](../../../shared_proof_support/NATIVE.md#environment) imported by [R](../satisfiability/Execution.lean#L9), the [BN254 certificate](../../../shared_proof_support/NATIVE.md#bn254) from [the field specialization](../../../shared_proof_support/satisfiability/Core.lean#L5). [unresolved] Transfer to the original circuit depends on [extraction and backend correspondence](../../transpile_lampe/TRUSTBOUNDARY.md).

</details>

<details>
<summary>Lean standard assumptions</summary>

[resolved] The agent review accepts `Classical.choice`, `Quot.sound`, `propext` for propositional equality and any imported classical or quotient reasoning in [the proof](theorem_1.lean#L11). The [kernel inventory](../../../../helper/global/kernel.json) gives the full set for `Ledger.allow_list.claim1` and each supporting lemma. [Replay](../../../../helper/global/replay.py) checks these names transitively.

</details>
