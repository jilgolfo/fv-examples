# Trust boundary for price_band satisfiability

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

Build v001. For each Lampe prime, including BN254, some complete public and private assignment returns unit successfully from the empty state. There are no fixed inputs.

## Case analysis

For reference 10000, band 100 and tick 5, the price 10050 has width 100, remainder 0 and 2010 steps. The scaled product is 1000000. The price is at least 9900 and below 10100, and 2010 times 5 is 10050. The [sample](../../Prover.toml) supplied candidate values. Lean checks the guards using [execution steps](../../../shared_proof_support/satisfiability/Steps.lean#L7-L26) derived from [Omni](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Semantics.lean#L51-L83). A failure cannot equal a successful final state. This proves existence only.

### Checked evidence

[`Price.satisfiable`](theorem.lean#L13) uses [`Price.sample`](Witness.lean#L15) and [R(x,w)](Witness.lean#L10-L12). The generated [main](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10) calls only builtins. Its own generated Main.env contains exactly that function. The proof uses that environment and no generics.

## Circuit trust boundary

Using this result for deployed proofs requires the verifier to bind the same public ABI and verification key. No verifier source was supplied. This is an unresolved deployment obligation, independent of the Lean proof.

<details>
<summary>Compiler assumptions</summary>

No compiler-generated axioms were found. [Noir compilation](https://github.com/noir-lang/noir/tree/74d6be658e1ad252f87943292ba09bdd4da80bd4) and [Lampe extraction](https://github.com/PlanetMacro/lampe/tree/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/src) · [unresolved]

Transferring [Price.satisfiable and Price.sample](Witness.lean#L10-L18) to the original circuit assumes that elaboration, unsigned checks, ABI visibility and lowering preserve the [generated entry](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10). The agent review compared the call arguments and operations. No theorem connects the checked definitions to ACIR or a proof backend.

</details>

<details>
<summary>Lean standard assumptions</summary>

The agent review accepts these three standard Lean foundations for [Price.satisfiable and Price.sample](Witness.lean#L10-L18). Each enters through the generated assertion’s [pure builtin](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Builtin/Basic.lean#L207-L210) and the [consequence and frame proofs](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Builtin/Basic.lean#L144-L164) of `Lampe.Builtin.newGenericPureBuiltin`. The transitive kernel inventory contains exactly these names.

- [`propext`](https://github.com/leanprover/lean4/blob/f72c35b3f637c8c6571d353742168ab66cc22c00/src/lean/Init/Core.lean#L1591) · [resolved] The consequence proof uses `eq_true` to rewrite propositions.
- [`Classical.choice`](https://github.com/leanprover/lean4/blob/f72c35b3f637c8c6571d353742168ab66cc22c00/src/lean/Init/Prelude.lean#L795) · [resolved] The frame proof uses [heap union commutativity](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/SeparationLogic/ValHeap.lean#L44-L51), then [`List.lookup_ext`](https://github.com/leanprover-community/mathlib4/blob/5e932f97dd25535344f80f9dd8da3aab83df0fe6/Mathlib/Data/List/Sigma.lean#L207), classical contradiction and proposition decidability.
- [`Quot.sound`](https://github.com/leanprover/lean4/blob/f72c35b3f637c8c6571d353742168ab66cc22c00/src/lean/Init/Core.lean#L1776) · [resolved] The frame proof uses finite map disjointness and keys, which use [`Multiset.map`](https://github.com/leanprover-community/mathlib4/blob/5e932f97dd25535344f80f9dd8da3aab83df0fe6/Mathlib/Data/Multiset/MapFold.lean#L47-L50) on the quotient by permutation.

</details>
