# Trust boundary for price_band · Q2.2

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

Completeness. For every ABI assignment, $`S\Rightarrow v\lt r+d`$. Upper guard. Symbols use [§10](../../specification/SPECIFICATION.md#10-circuit-statement).

## Checked declaration

[Price.fractional](theorem_10.lean#L8) · [Price.upperGuard](theorem_10.lean#L17). The counterexample has no witness premises. The domain statement, where given, assumes the intended relation.

## Case analysis

The strict upper check after rounding down can exclude an interior price. F4 · At (101, 100, 1, 102, 1, 100, 102), the allowed distance is 1.01. Distance 1 is strictly inside, but the upper guard demands 102 < 102. This exclusion persists under an inclusive exact distance rule. See [requirement](../../../../docs/specification.md#L33), [price_band main](../../src/main.nr#L3-L23) and [price_band translation](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10-L22). The extraction is unpatched. The upper guard holds precisely below reference plus whole width.

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| All valid upper prices | not in the circuit | [Price.fractional](theorem_10.lean#L8) · [Price.upperGuard](theorem_10.lean#L17) | [price_band main](../../src/main.nr#L3-L23) | none found |

The checked counterexample refutes the original implication at assignment scope.

Refuted for v001. This guard is a local condition. The composition row addresses execution.

## Circuit trust boundary

No further mathematical premise. The [exchange verifier](../../../../docs/specification.md#L3) must bind the proof to the intended public reference, band and tick and the correct circuit. This downstream use is [unresolved]. No contract is supplied. A separate positive tick check would exclude zero ticks at integration. It is absent from the entry.

<details>
<summary>Compiler assumptions</summary>

- Source correspondence · [unresolved] Transferring this result from [price_band translation](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10-L22) to [price_band main](../../src/main.nr#L3-L23) relies on [Lampe extraction](https://github.com/PlanetMacro/lampe/tree/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/src), [Noir](https://github.com/noir-lang/noir/tree/74d6be658e1ad252f87943292ba09bdd4da80bd4/compiler) and the [execution rules](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Semantics.lean#L30-L94). Replay checks the generated files, without an equivalence theorem for emitted constraints, proof generation or verification. There are no local patches.



</details>

<details>
<summary>Lean standard assumptions</summary>

[Q2.2 inventory](../../../../build-parameters.json) records the full `Lean.collectAxioms` result for the declarations above. The cited declarations use the [intended relation](../property_1/Execution.lean#L48). This arithmetic result uses only the supplied values and the specified inequalities. No axioms were found.

No kernel axioms found.

</details>
