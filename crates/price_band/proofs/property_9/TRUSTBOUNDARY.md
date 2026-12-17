# Trust boundary for price_band · Q2.1

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

Completeness. For every ABI assignment, $`S\Rightarrow D\land d\le r\land r-d\le v`$. Division and lower guards. Symbols use [§10](../../specification/SPECIFICATION.md#10-circuit-statement).

## Checked declaration

[Price.lowerGuards](theorem_9.lean#L13). The premise is the intended relation on the same values.

## Case analysis

Division fixes width and remainder. The basis point limit prevents subtraction underflow. The lower distance bound and remainder below 10000 imply the lower comparison by integrality. See [requirement](../../../../docs/specification.md#L33), [price_band main](../../src/main.nr#L3-L23) and [price_band translation](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10-L22). The extraction is unpatched.

Verified for v001. This guard is a local condition. The composition row addresses execution.

## Circuit trust boundary

No further mathematical premise. The [exchange verifier](../../../../docs/specification.md#L3) must bind the proof to the intended public reference, band and tick and the correct circuit. This downstream use is [unresolved]. No contract is supplied. A separate positive tick check would exclude zero ticks at integration. It is absent from the entry.

<details>
<summary>Compiler assumptions</summary>

- Source correspondence · [unresolved] Transferring this result from [price_band translation](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10-L22) to [price_band main](../../src/main.nr#L3-L23) relies on [Lampe extraction](https://github.com/PlanetMacro/lampe/tree/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/src), [Noir](https://github.com/noir-lang/noir/tree/74d6be658e1ad252f87943292ba09bdd4da80bd4/compiler) and the [execution rules](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Semantics.lean#L30-L94). Replay checks the generated files, without an equivalence theorem for emitted constraints, proof generation or verification. There are no local patches.



</details>

<details>
<summary>Lean standard assumptions</summary>

[Q2.1 inventory](../../../../build-parameters.json) records the full `Lean.collectAxioms` result for the declarations above. The cited declarations use the [intended relation](../property_1/Execution.lean#L48). The [omega proof](theorem_9.lean#L16-L18) discharges the natural number inequalities using its linear arithmetic certificates.

- `Quot.sound` · [resolved] Quotient equality supports extensional reasoning through Lean’s libraries.
- `propext` · [resolved] Propositional extensionality permits rewriting equivalent propositions.

</details>
