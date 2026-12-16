# Trust boundary for secret_commitment Q2.1

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

For all v001 ABI assignments, unique opening requires $`S_2\Rightarrow (a\ne a^{\prime}\Rightarrow H(a)\ne H(a^{\prime}))`$. See the [requirement](../../specification/SPECIFICATION.md#q-2).

## Checked declaration

[claim5](theorem_5.lean#L11) is verified for every pair satisfying [S₂](../property_1/Facts.lean#L7-L9) with distinct secrets. Each assigned digest equals the modeled hash of its secret. S₂ requires distinct assigned digests when the secrets differ.

## Case analysis

For distinct secrets, substituting both digest equations transfers the inequality from S₂ to the two hashes. For a repeated secret, using its digest twice is valid and [both calls can succeed](../property_6/theorem_6.lean#L11). No inequality is required in that case.

Compare the [requirement](../../specification/SPECIFICATION.md#q-2) with [secret_commitment main](../../src/main.nr#L2-L4) and the [unpatched translation](../../transpile_lampe/secret_commitment-0.0.0/Extracted/Main.lean#L10). [binding](../property_1/Facts.lean#L11) proves both digest equations. [residual](../property_1/Facts.lean#L14) proves that universal separation of accepted pairs is equivalent to injectivity of the modeled hash over 32-byte messages. An equal-size domain and codomain alone do not decide injectivity. Valid pairs can execute independently.

The exact [execution equivalence](../satisfiability/Execution.lean#L12) connects the entry guards and the assigned return to the generated call. This pair uses two independent calls to the same entry at local revision `035ae05`.

## Circuit trust boundary

The verifier must bind public values in ABI order. Its implementation was unavailable. Interoperability depends on agreement with the deployed BLAKE3 implementation. No collision assumption is used.

<details>
<summary>Compiler assumptions</summary>

[unresolved] Native evaluation enters through the [BN254 certificate](../../../shared_proof_support/NATIVE.md#bn254) from [the field specialization](../../../shared_proof_support/satisfiability/Core.lean#L5). [unresolved] Transfer to the original circuit depends on [extraction and backend correspondence](../../transpile_lampe/TRUSTBOUNDARY.md).

</details>

<details>
<summary>Lean standard assumptions</summary>

[resolved] The agent review accepts `Classical.choice`, `Quot.sound`, `propext` for propositional equality and any imported classical or quotient reasoning in [the proof](theorem_5.lean#L11). The [kernel inventory](../../../../helper/global/kernel.json) gives the full set for `Ledger.secret_commitment.claim5` and each supporting lemma. [Replay](../../../../helper/global/replay.py) checks these names transitively.

</details>
