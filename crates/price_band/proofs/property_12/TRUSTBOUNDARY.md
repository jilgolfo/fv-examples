# Trust boundary for price_band Q-shared.1

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

Build v001 · completeness. Full completeness for all typed public x and private w, $`S(x,w)\Rightarrow R(x,w)`$. `reference` (r), `band_bps` (b), `tick` (h), `price` (a), `width` (m), `rest` (d), `steps` (s).

## Case analysis

The [entry](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10-L18) uses the values in [ABI order](../satisfiability/Witness.lean#L10-L12). The local constructions use the same private values. Applying the reverse [characterization](../property_1/Model.lean#L52) discharges the checked arithmetic and gives one successful return. Components are [`Price.rateCheck`](../property_8/theorem_8.lean#L10), [`Price.divisionCheck`](../property_9/theorem_9.lean#L10), [`Price.bandCheck`](../property_10/theorem_10.lean#L10), [`Price.gridCheck`](../property_11/theorem_11.lean#L10).

### Checked evidence

[`Price.completeness`](theorem_12.lean#L14) proves the implication. The result holds for every Lampe prime, including BN254. No extra premises apply.

## Circuit trust boundary

No external check is assumed. The [verifier](../../../../docs/specification.md#L3) must bind the public inputs to the intended instance for deployment. No verifier was supplied for this agent review.

<details>
<summary>Compiler assumptions</summary>

No compiler-generated axioms were found. [Noir compilation](https://github.com/noir-lang/noir/tree/74d6be658e1ad252f87943292ba09bdd4da80bd4) and [Lampe extraction](https://github.com/PlanetMacro/lampe/tree/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/src) · [unresolved]

Transferring [Price.completeness](theorem_12.lean#L14) to the original circuit assumes that elaboration, unsigned checks, ABI visibility and lowering preserve the [generated entry](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10-L18). The agent review compared the call arguments and operations. No theorem connects the checked definitions to ACIR or a proof backend.

</details>

<details>
<summary>Lean standard assumptions</summary>

The agent review accepts these three standard Lean foundations for [Price.completeness](theorem_12.lean#L14). Each enters through the generated assertion’s [pure builtin](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Builtin/Basic.lean#L207-L210) and the [consequence and frame proofs](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Builtin/Basic.lean#L144-L164) of `Lampe.Builtin.newGenericPureBuiltin`. The transitive kernel inventory contains exactly these names.

- [`propext`](https://github.com/leanprover/lean4/blob/f72c35b3f637c8c6571d353742168ab66cc22c00/src/lean/Init/Core.lean#L1591) · [resolved] The consequence proof uses `eq_true` to rewrite propositions.
- [`Classical.choice`](https://github.com/leanprover/lean4/blob/f72c35b3f637c8c6571d353742168ab66cc22c00/src/lean/Init/Prelude.lean#L795) · [resolved] The frame proof uses [heap union commutativity](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/SeparationLogic/ValHeap.lean#L44-L51), then [`List.lookup_ext`](https://github.com/leanprover-community/mathlib4/blob/5e932f97dd25535344f80f9dd8da3aab83df0fe6/Mathlib/Data/List/Sigma.lean#L207), classical contradiction and proposition decidability.
- [`Quot.sound`](https://github.com/leanprover/lean4/blob/f72c35b3f637c8c6571d353742168ab66cc22c00/src/lean/Init/Core.lean#L1776) · [resolved] The frame proof uses finite map disjointness and keys, which use [`Multiset.map`](https://github.com/leanprover-community/mathlib4/blob/5e932f97dd25535344f80f9dd8da3aab83df0fe6/Mathlib/Data/Multiset/MapFold.lean#L47-L50) on the quotient by permutation.

</details>
