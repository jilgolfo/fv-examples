# Trust boundary for price_band Q2.2

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

Build v001 · completeness. Safe band comparisons for all typed public x and private w, $`S(x,w)\Rightarrow m\le r\land r\le a+m\land a\lt r+m`$. `reference` (r), `band_bps` (b), `tick` (h), `price` (a), `width` (m), `rest` (d), `steps` (s).

## Case analysis

The [entry](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10-L18) uses the values in [ABI order](../satisfiability/Witness.lean#L10-L12). The [ideal predicate](../property_1/Model.lean#L15) supplies the operands and guards. Multiplying the rate bound by the reference and using the decomposition gives width at most reference, preventing subtraction underflow.

### Checked evidence

[`Price.bandCheck`](theorem_10.lean#L10) proves the implication. This is an integer implication. No extra premises apply.

## Circuit trust boundary

No external check is assumed. The [verifier](../../../../docs/specification.md#L3) must bind the public inputs to the intended instance for deployment. No verifier was supplied for this agent review.

<details>
<summary>Compiler assumptions</summary>

No compiler-generated axioms were found. [Noir compilation](https://github.com/noir-lang/noir/tree/74d6be658e1ad252f87943292ba09bdd4da80bd4) and [Lampe extraction](https://github.com/PlanetMacro/lampe/tree/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/src) · [unresolved]

Transferring [Price.bandCheck](theorem_10.lean#L10) to the original circuit assumes that elaboration, unsigned checks, ABI visibility and lowering preserve the [generated entry](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10-L18). The agent review compared the call arguments and operations. No theorem connects the checked definitions to ACIR or a proof backend.

</details>

<details>
<summary>Lean standard assumptions</summary>

The agent review accepts these standard Lean foundations for [`Price.bandCheck`](theorem_10.lean#L10) through the [omega proof](theorem_10.lean#L13-L14) and its order rewrites. The checked dependencies are [propositional extensionality](https://github.com/leanprover/lean4/blob/f72c35b3f637c8c6571d353742168ab66cc22c00/src/lean/Init/Core.lean#L1591) and [quotient soundness](https://github.com/leanprover/lean4/blob/f72c35b3f637c8c6571d353742168ab66cc22c00/src/lean/Init/Core.lean#L1776). `propext`, `Quot.sound` · [resolved]

</details>
