# Trust boundary for price_band · P2.3

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

For every ABI assignment, $`R\Rightarrow 10000v\lt10000r+ra`$.

## Checked declaration

No checked declaration yet.

## Case analysis

Check strict upper distance.

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| Strict upper distance | proof open | none | [price_band main](../../src/main.nr#L3-L23) | none found |

Check the generated call against $`R\Rightarrow 10000v\lt10000r+ra`$.

## Circuit trust boundary

The [exchange verifier](../../../../docs/specification.md#L3) must bind the proof to the intended public reference, band and tick and the correct circuit. This downstream use is [unresolved]. No contract is supplied. A separate positive tick check would exclude zero ticks at integration. It is absent from the entry.

<details>
<summary>Compiler assumptions</summary>

- Source correspondence · [unresolved] Transferring this result from [price_band translation](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10-L22) to [price_band main](../../src/main.nr#L3-L23) relies on [Lampe extraction](https://github.com/PlanetMacro/lampe/tree/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/src), [Noir](https://github.com/noir-lang/noir/tree/74d6be658e1ad252f87943292ba09bdd4da80bd4/compiler) and the [execution rules](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Semantics.lean#L30-L94). Replay checks the generated files, without an equivalence theorem for emitted constraints, proof generation or verification. There are no local patches.



</details>

<details>
<summary>Lean standard assumptions</summary>

[P2.3 inventory](../../../../build-parameters.json) records the full `Lean.collectAxioms` result for the declarations above. Kernel dependencies await a checked theorem.

Kernel dependencies await a checked theorem.

</details>
