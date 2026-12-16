# Trust boundary for price_band Q2.1

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

Build v001 · completeness. Realize division for all typed public x and private w, $`S(x,w)\Rightarrow d\lt B\land rb=mB+d`$. `reference` (r), `band_bps` (b), `tick` (h), `price` (a), `width` (m), `rest` (d), `steps` (s).

## Case analysis

The [entry](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10-L18) uses the values in [ABI order](../satisfiability/Witness.lean#L10-L12). The [ideal predicate](../property_1/Model.lean#L15) supplies the operands and guards. The local condition is sufficient for this part of the trace. The final row combines all parts.

The same supplied remainder and width witness the division, with no substitution.

### Checked evidence

[`Price.divisionCheck`](theorem_9.lean#L10) proves the implication. This is an integer implication. No extra premises apply.

## Circuit trust boundary

No external check is assumed. The [verifier](../../../../docs/specification.md#L3) must bind the public inputs to the intended instance for deployment. No verifier was supplied for this agent review.

<details>
<summary>Compiler assumptions</summary>

No compiler-generated axioms were found. [Noir compilation](https://github.com/noir-lang/noir/tree/74d6be658e1ad252f87943292ba09bdd4da80bd4) and [Lampe extraction](https://github.com/PlanetMacro/lampe/tree/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/src) · [unresolved]

Transferring [Price.divisionCheck](theorem_9.lean#L10) to the original circuit assumes that elaboration, unsigned checks, ABI visibility and lowering preserve the [generated entry](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10-L18). The agent review compared the call arguments and operations. No theorem connects the checked definitions to ACIR or a proof backend.

</details>

<details>
<summary>Lean standard assumptions</summary>

No entries were found.

</details>
