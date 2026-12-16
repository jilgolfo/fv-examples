# Trust boundary for price_band P2.2

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

Build v001 · soundness. Strict lower edge for all typed public x and private w, $`R(x,w)\Rightarrow r\lt a+m`$. `reference` (r), `band_bps` (b), `tick` (h), `price` (a), `width` (m), `rest` (d), `steps` (s).

## Case analysis

The price may equal the lower band edge. See [Owner](../../../../docs/specification.md#L32-L34) and the [strict reading](../../specification/SPEC_DECISIONS.md#d1). The [original entry](../../src/main.nr#L3-L23) and [unpatched translation](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10-L18) use the same comparisons and operands. Lean refutes the full implication above.

Accepted in ABI order, `(10000, 100, 5, 9900, 100, 0, 1980)`. See [`Price.edgeCase`](../property_3/theorem_3.lean#L6).

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| Strict lower edge $`r\lt a+m`$ | not in the circuit | [`Price.lowerStrict`](../property_3/theorem_3.lean#L15) | [main](../../src/main.nr#L18) | none found |

[F3 · Lower band equality](../property_3/theorem_3.lean#L22) is accepted. The [price comparisons and grid](../../src/main.nr#L18-L22) permit a grid point at that edge. This conflicts with the agent’s open-interval interpretation. The owner did not specify endpoint inclusion.

### Checked evidence

[`Price.lowerStrict`](theorem_3.lean#L15) proves the negation. The result holds for every Lampe prime, including BN254. No extra premises apply.

## Circuit trust boundary

No external check is assumed. The [verifier](../../../../docs/specification.md#L3) must bind the public inputs to the intended instance for deployment. No verifier was supplied for this agent review.

<details>
<summary>Compiler assumptions</summary>

No compiler-generated axioms were found. [Noir compilation](https://github.com/noir-lang/noir/tree/74d6be658e1ad252f87943292ba09bdd4da80bd4) and [Lampe extraction](https://github.com/PlanetMacro/lampe/tree/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/src) · [unresolved]

Transferring [Price.lowerStrict](theorem_3.lean#L15) to the original circuit assumes that elaboration, unsigned checks, ABI visibility and lowering preserve the [generated entry](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10-L18). The agent review compared the call arguments and operations. No theorem connects the checked definitions to ACIR or a proof backend.

</details>

<details>
<summary>Lean standard assumptions</summary>

The agent review accepts these three standard Lean foundations for [Price.lowerStrict](theorem_3.lean#L15). Each enters through the generated assertion’s [pure builtin](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Builtin/Basic.lean#L207-L210) and the [consequence and frame proofs](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Builtin/Basic.lean#L144-L164) of `Lampe.Builtin.newGenericPureBuiltin`. The transitive kernel inventory contains exactly these names.

- [`propext`](https://github.com/leanprover/lean4/blob/f72c35b3f637c8c6571d353742168ab66cc22c00/src/lean/Init/Core.lean#L1591) · [resolved] The consequence proof uses `eq_true` to rewrite propositions.
- [`Classical.choice`](https://github.com/leanprover/lean4/blob/f72c35b3f637c8c6571d353742168ab66cc22c00/src/lean/Init/Prelude.lean#L795) · [resolved] The frame proof uses [heap union commutativity](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/SeparationLogic/ValHeap.lean#L44-L51), then [`List.lookup_ext`](https://github.com/leanprover-community/mathlib4/blob/5e932f97dd25535344f80f9dd8da3aab83df0fe6/Mathlib/Data/List/Sigma.lean#L207), classical contradiction and proposition decidability.
- [`Quot.sound`](https://github.com/leanprover/lean4/blob/f72c35b3f637c8c6571d353742168ab66cc22c00/src/lean/Init/Core.lean#L1776) · [resolved] The frame proof uses finite map disjointness and keys, which use [`Multiset.map`](https://github.com/leanprover-community/mathlib4/blob/5e932f97dd25535344f80f9dd8da3aab83df0fe6/Mathlib/Data/Multiset/MapFold.lean#L47-L50) on the quotient by permutation.

</details>
