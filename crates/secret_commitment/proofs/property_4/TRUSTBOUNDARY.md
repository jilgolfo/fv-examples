# Trust boundary for secret_commitment Q1.1

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

For all v001 ABI assignments, digest binding requires $`S(x,w)\Rightarrow (R(x,w))`$. See the [requirement](../../specification/SPECIFICATION.md#q-1).

## Checked declaration

[claim4](theorem_4.lean#L11) is the verified implication. It uses the specified valid assignment, including any displayed guard.

## Case analysis

Compare the [requirement](../../specification/SPECIFICATION.md#q-1) with [secret_commitment main](../../src/main.nr#L2-L4) and the [unpatched translation](../../transpile_lampe/secret_commitment-0.0.0/Extracted/Main.lean#L10). [binding](../property_1/Facts.lean#L11) proves both digest equations. [residual](../property_1/Facts.lean#L14) proves that universal separation of accepted pairs is equivalent to injectivity of the modeled hash over 32-byte messages. An equal-size domain and codomain alone do not decide injectivity. Valid pairs can execute independently.

The exact [execution equivalence](../satisfiability/Execution.lean#L12) connects the entry guards and the assigned return to the generated call. The proof uses the single-entry scope at local revision `035ae05`.

## Circuit trust boundary

The verifier must bind public values in ABI order. Its implementation was unavailable. Interoperability depends on agreement with the deployed BLAKE3 implementation. No collision assumption is used.

<details>
<summary>Compiler assumptions</summary>

[unresolved] Native evaluation enters through the [environment certificates](../../../shared_proof_support/NATIVE.md#environment) imported by [R](../satisfiability/Execution.lean#L9), the [BN254 certificate](../../../shared_proof_support/NATIVE.md#bn254) from [the field specialization](../../../shared_proof_support/satisfiability/Core.lean#L5). [unresolved] Transfer to the original circuit depends on [extraction and backend correspondence](../../transpile_lampe/TRUSTBOUNDARY.md).

</details>

<details>
<summary>Lean standard assumptions</summary>

[resolved] The agent review accepts `Classical.choice`, `Quot.sound`, `propext` for propositional equality and any imported classical or quotient reasoning in [the proof](theorem_4.lean#L11). The [kernel inventory](../../../../helper/global/kernel.json) gives the full set for `Ledger.secret_commitment.claim4` and each supporting lemma. [Replay](../../../../helper/global/replay.py) checks these names transitively.

</details>
