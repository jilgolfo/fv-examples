# Trust boundary for price_band P-shared.1

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

Build v001 · soundness. Full soundness for all typed public x and private w, $`R(x,w)\Rightarrow S(x,w)`$. `reference` (r), `band_bps` (b), `tick` (h), `price` (a), `width` (m), `rest` (d), `steps` (s).

## Case analysis

A zero tick passes when the price is zero and the band reaches zero. The price may also equal the lower band edge. See [Owner](../../../../docs/specification.md#L32-L34) and the [strict reading](../../specification/SPEC_DECISIONS.md#d1). The [public tick](../../src/main.nr#L6) enters only the product at [line 22](../../src/main.nr#L22). No positivity check exists. This violates an explicit requirement, independent of endpoint policy. The [original entry](../../src/main.nr#L3-L23) and [unpatched translation](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10-L18) use the same comparisons and operands. Lean refutes the full implication above.

Accepted in ABI order, `(10000, 100, 5, 9900, 100, 0, 1980)`. See [`Price.edgeCase`](../property_3/theorem_3.lean#L6). Accepted in ABI order, `(1, 10000, 0, 0, 1, 0, 0)`. See [`Price.zeroCase`](../property_5/theorem_5.lean#L6). Zero tick forces zero price and equality at the lower edge, so it cannot violate positivity in isolation under an open band.

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| Rate limit $`b\le B`$ | proved | [`Price.rate`](../property_1/theorem_1.lean#L10) | [main](../../src/main.nr#L13) | not needed |
| Canonical division $`d\lt B\land rb=mB+d`$ | proved | [`Price.division`](../property_2/theorem_2.lean#L10) | [main](../../src/main.nr#L14-L15) | not needed |
| Strict lower edge $`r\lt a+m`$ | not in the circuit | [`Price.lowerStrict`](../property_3/theorem_3.lean#L15) | [main](../../src/main.nr#L18) | none found |
| Strict upper edge $`a\lt r+m`$ | proved | [`Price.upperStrict`](../property_4/theorem_4.lean#L10) | [main](../../src/main.nr#L19) | not needed |
| Positive tick $`0\lt h`$ | not in the circuit | [`Price.positiveTick`](../property_5/theorem_5.lean#L15) | [main](../../src/main.nr#L22) | none found |
| Tick count and divisibility $`a=sh`$ | proved | [`Price.multiple`](../property_6/theorem_6.lean#L10) | [main](../../src/main.nr#L22) | not needed |

The [retained composition](theorem_7.lean#L20) combines all other clauses with the inclusive lower edge and the precise zero-tick exception.

[F1 · Zero tick](../property_5/theorem_5.lean#L23) is confirmed. The exception requires a positive reference, rate 10000, width equal to reference, and zero price and remainder. Enforce a positive tick before evaluating the grid equation to exclude this case.

[F3 · Lower band equality](../property_3/theorem_3.lean#L22) is accepted. The [price comparisons and grid](../../src/main.nr#L18-L22) permit a grid point at that edge. This conflicts with the agent’s open-interval interpretation. The owner did not specify endpoint inclusion.

### Checked evidence

[`Price.soundness`](theorem_7.lean#L16) proves the negation. The result holds for every Lampe prime, including BN254. No extra premises apply.

## Circuit trust boundary

No external check is assumed. The [verifier](../../../../docs/specification.md#L3) must bind the public inputs to the intended instance for deployment. No verifier was supplied for this agent review.

<details>
<summary>Compiler assumptions</summary>

No compiler-generated axioms were found. [Noir compilation](https://github.com/noir-lang/noir/tree/74d6be658e1ad252f87943292ba09bdd4da80bd4) and [Lampe extraction](https://github.com/PlanetMacro/lampe/tree/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/src) · [unresolved]

Transferring [Price.soundness](theorem_7.lean#L16) to the original circuit assumes that elaboration, unsigned checks, ABI visibility and lowering preserve the [generated entry](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10-L18). The agent review compared the call arguments and operations. No theorem connects the checked definitions to ACIR or a proof backend.

</details>

<details>
<summary>Lean standard assumptions</summary>

The agent review accepts these three standard Lean foundations for [Price.soundness](theorem_7.lean#L16). Each enters through the generated assertion’s [pure builtin](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Builtin/Basic.lean#L207-L210) and the [consequence and frame proofs](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Builtin/Basic.lean#L144-L164) of `Lampe.Builtin.newGenericPureBuiltin`. The transitive kernel inventory contains exactly these names.

- [`propext`](https://github.com/leanprover/lean4/blob/f72c35b3f637c8c6571d353742168ab66cc22c00/src/lean/Init/Core.lean#L1591) · [resolved] The consequence proof uses `eq_true` to rewrite propositions.
- [`Classical.choice`](https://github.com/leanprover/lean4/blob/f72c35b3f637c8c6571d353742168ab66cc22c00/src/lean/Init/Prelude.lean#L795) · [resolved] The frame proof uses [heap union commutativity](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/SeparationLogic/ValHeap.lean#L44-L51), then [`List.lookup_ext`](https://github.com/leanprover-community/mathlib4/blob/5e932f97dd25535344f80f9dd8da3aab83df0fe6/Mathlib/Data/List/Sigma.lean#L207), classical contradiction and proposition decidability.
- [`Quot.sound`](https://github.com/leanprover/lean4/blob/f72c35b3f637c8c6571d353742168ab66cc22c00/src/lean/Init/Core.lean#L1776) · [resolved] The frame proof uses finite map disjointness and keys, which use [`Multiset.map`](https://github.com/leanprover-community/mathlib4/blob/5e932f97dd25535344f80f9dd8da3aab83df0fe6/Mathlib/Data/Multiset/MapFold.lean#L47-L50) on the quotient by permutation.

</details>
