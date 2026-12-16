# Trust boundary for allow_list satisfiability

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

Some public and private values permit a successful BN254 execution of [allow_list main](../../src/main.nr#L2-L16). Use a fresh u32 position, check array bounds and compare the selected field with item.

## Checked declaration

[satisfiable](theorem.lean#L12) has no premises. [run](Execution.lean#L12) characterizes success from the empty state using the actual declaration. The arguments come from [Prover.toml](../../Prover.toml).

## Case analysis

Lean checks list [11,22,33,44], item 22 and internal index 1. [Returns](../../../shared_proof_support/satisfiability/Core.lean#L14) requires a finite Omni derivation and a specific successful result admitted by every postcondition. [Sequencing and unique lookup](../../../shared_proof_support/satisfiability/Core.lean#L19) resolve the call and its intermediate steps. Failure alone cannot witness this claim.

## Circuit trust boundary

An external verifier must bind the public ABI. No verifier source was supplied. This is an existence result for the translated relation.

<details>
<summary>Compiler assumptions</summary>

- [unresolved] The [extraction report](../../transpile_lampe/TRUSTBOUNDARY.md) identifies the translation and backend correspondence needed for Noir.
- [unresolved] [run](Execution.lean#L12) and [satisfiable](theorem.lean#L12) use the generated environment via [R](../satisfiability/Execution.lean#L9) and the [BN254 specialization](../../../shared_proof_support/satisfiability/Core.lean#L5). The kernel inventory includes every [environment](../../../shared_proof_support/NATIVE.md#environment) and [BN254](../../../shared_proof_support/NATIVE.md#bn254) native decision listed there. These rely on Lean's compiler and runtime.

</details>

<details>
<summary>Lean standard assumptions</summary>

[resolved] The agent review accepts `propext`, `Quot.sound` and `Classical.choice` for the logical, quotient and classical reasoning in Lampe, including the [field representation](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Data/Field.lean#L18) and [semantics](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Semantics.lean#L30). The [replay](../../../../helper/global/replay.py) checks the transitive inventory for `Ledger.allow_list.run`, `Ledger.allow_list.satisfiable`.

</details>
