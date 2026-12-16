# Trust boundary for bid_range P-shared.1

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

Build v001 · soundness. Full soundness for all typed public x and private w, $`R(x,w)\Rightarrow S(x,w)`$. `floor` (f), `cap` (c), `bid` (a).

## Case analysis

The bid may equal the floor. See [Owner](../../../../docs/specification.md#L21) and the [strict reading](../../specification/SPEC_DECISIONS.md#d1). The [original entry](../../src/main.nr#L3-L6) and [unpatched translation](../../transpile_lampe/bid_range-0.0.0/Extracted/Main.lean#L10-L14) use the same comparisons and operands. Lean refutes the full implication above.

Accepted in ABI order, `(100, 200, 100)`. See [`Bid.floorCase`](../property_1/theorem_1.lean#L6).

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| Strict floor $`f\lt a`$ | not in the circuit | [`Bid.floorStrict`](../property_1/theorem_1.lean#L15) | [main](../../src/main.nr#L4) | none found |
| Strict cap $`a\lt c`$ | proved | [`Bid.capStrict`](../property_2/theorem_2.lean#L10) | [main](../../src/main.nr#L5) | not needed |

The [retained composition](theorem_3.lean#L16) combines all other clauses with the inclusive lower edge.

[F2 · Floor equality](../property_1/theorem_1.lean#L21) is accepted because [both bid uses](../../src/main.nr#L3-L5) permit it when the cap is higher. This conflicts with the agent’s open-interval interpretation. The owner did not specify endpoint inclusion.

### Checked evidence

[`Bid.soundness`](theorem_3.lean#L12) proves the negation. The result holds for every Lampe prime, including BN254. No extra premises apply.

## Circuit trust boundary

No external check is assumed. The [verifier](../../../../docs/specification.md#L3) must bind the public inputs to the intended instance for deployment. No verifier was supplied for this agent review.

<details>
<summary>Compiler assumptions</summary>

No compiler-generated axioms were found. [Noir compilation](https://github.com/noir-lang/noir/tree/74d6be658e1ad252f87943292ba09bdd4da80bd4) and [Lampe extraction](https://github.com/PlanetMacro/lampe/tree/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/src) · [unresolved]

Transferring [Bid.soundness](theorem_3.lean#L12) to the original circuit assumes that elaboration, unsigned checks, ABI visibility and lowering preserve the [generated entry](../../transpile_lampe/bid_range-0.0.0/Extracted/Main.lean#L10-L14). The agent review compared the call arguments and operations. No theorem connects the checked definitions to ACIR or a proof backend.

</details>

<details>
<summary>Lean standard assumptions</summary>

The agent review accepts these three standard Lean foundations for [Bid.soundness](theorem_3.lean#L12). Each enters through the generated assertion’s [pure builtin](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Builtin/Basic.lean#L207-L210) and the [consequence and frame proofs](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Builtin/Basic.lean#L144-L164) of `Lampe.Builtin.newGenericPureBuiltin`. The transitive kernel inventory contains exactly these names.

- [`propext`](https://github.com/leanprover/lean4/blob/f72c35b3f637c8c6571d353742168ab66cc22c00/src/lean/Init/Core.lean#L1591) · [resolved] The consequence proof uses `eq_true` to rewrite propositions.
- [`Classical.choice`](https://github.com/leanprover/lean4/blob/f72c35b3f637c8c6571d353742168ab66cc22c00/src/lean/Init/Prelude.lean#L795) · [resolved] The frame proof uses [heap union commutativity](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/SeparationLogic/ValHeap.lean#L44-L51), then [`List.lookup_ext`](https://github.com/leanprover-community/mathlib4/blob/5e932f97dd25535344f80f9dd8da3aab83df0fe6/Mathlib/Data/List/Sigma.lean#L207), classical contradiction and proposition decidability.
- [`Quot.sound`](https://github.com/leanprover/lean4/blob/f72c35b3f637c8c6571d353742168ab66cc22c00/src/lean/Init/Core.lean#L1776) · [resolved] The frame proof uses finite map disjointness and keys, which use [`Multiset.map`](https://github.com/leanprover-community/mathlib4/blob/5e932f97dd25535344f80f9dd8da3aab83df0fe6/Mathlib/Data/Multiset/MapFold.lean#L47-L50) on the quotient by permutation.

</details>
