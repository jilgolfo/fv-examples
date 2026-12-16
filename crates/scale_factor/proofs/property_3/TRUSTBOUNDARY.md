# Trust boundary for scale_factor P-shared.1

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

For all v001 ABI assignments, joint guarantee requires $`R(x,w)\Rightarrow S(x,w)`$. See the [requirement](../../specification/SPECIFICATION.md#p-2).

## Checked declaration

[claim3](theorem_3.lean#L11) is the checked refutation. It supplies fixed values without hypotheses.

## Case analysis

The return lacks a nonzero check. A square root of minus one gives scale zero. Compare the [requirement](../../specification/SPECIFICATION.md#p-2) with [scale_factor main](../../src/main.nr#L2-L4) and the [unpatched translation](../../transpile_lampe/scale_factor-0.0.0/Extracted/Main.lean#L10). [formula](../property_1/Facts.lean#L18) gives the exact output. [zeroScale](../property_1/Facts.lean#L13) proves that input `21888242871839275217838484774961031246007050428528088939761107053157389710902` produces zero. The field squares this value to minus one. Every pair meeting the equation and the nonzero requirement can succeed.

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| Scale formula | proved | [claim1](../property_1/theorem_1.lean#L11) | [scale_factor main](../../src/main.nr#L2-L4) | not needed |
| The return lacks a nonzero check. A square root of minus one gives scale zero. | not in the circuit | [claim3](theorem_3.lean#L11) refutes this part | [scale_factor main](../../src/main.nr#L2-L4) | none found |

The exact [execution equivalence](../satisfiability/Execution.lean#L12) connects the entry guards and the assigned return to the generated call. The proof uses the single-entry scope at local revision `035ae05`.

## Circuit trust boundary

The verifier must bind public values in ABI order. Its implementation was unavailable. The settlement contract needs a separate nonzero guarantee before division.

<details>
<summary>Compiler assumptions</summary>

[unresolved] Native evaluation enters through the [environment certificates](../../../shared_proof_support/NATIVE.md#environment) imported by [R](../satisfiability/Execution.lean#L9), the [BN254 certificate](../../../shared_proof_support/NATIVE.md#bn254) from [the field specialization](../../../shared_proof_support/satisfiability/Core.lean#L5). [unresolved] Transfer to the original circuit depends on [extraction and backend correspondence](../../transpile_lampe/TRUSTBOUNDARY.md).

</details>

<details>
<summary>Lean standard assumptions</summary>

[resolved] The agent review accepts `Classical.choice`, `Quot.sound`, `propext` for propositional equality and any imported classical or quotient reasoning in [the proof](theorem_3.lean#L11). The [kernel inventory](../../../../helper/global/kernel.json) gives the full set for `Ledger.scale_factor.claim3` and each supporting lemma. [Replay](../../../../helper/global/replay.py) checks these names transitively.

</details>
