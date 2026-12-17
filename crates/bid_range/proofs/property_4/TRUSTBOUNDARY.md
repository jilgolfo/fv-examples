# Trust boundary for bid_range · Q1.1

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

Completeness. For every ABI assignment, $`S\Rightarrow f\le b\land b\lt c`$. Both comparison guards. Symbols use [§10](../../specification/SPECIFICATION.md#10-circuit-statement).

## Checked declaration

[Bid.guards](theorem_4.lean#L12). The premise is the intended relation on the same values.

## Case analysis

Both intended strict inequalities imply the two implemented comparisons on the same u64 values. See [requirement](../../../../docs/specification.md#L21), [bid_range main](../../src/main.nr#L3-L6) and [bid_range translation](../../transpile_lampe/bid_range-0.0.0/Extracted/Main.lean#L10-L18). The extraction is unpatched.

Verified for v001. This guard is a local condition. The composition row addresses execution.

## Circuit trust boundary

No further mathematical premise. The [exchange verifier](../../../../docs/specification.md#L3) must bind the proof to the intended public floor and cap and the correct circuit. This downstream use is [unresolved]. No contract is supplied. A verifier seeing only the public bounds cannot directly check private bid equality.

<details>
<summary>Compiler assumptions</summary>

- Source correspondence · [unresolved] Transferring this result from [bid_range translation](../../transpile_lampe/bid_range-0.0.0/Extracted/Main.lean#L10-L18) to [bid_range main](../../src/main.nr#L3-L6) relies on [Lampe extraction](https://github.com/PlanetMacro/lampe/tree/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/src), [Noir](https://github.com/noir-lang/noir/tree/74d6be658e1ad252f87943292ba09bdd4da80bd4/compiler) and the [execution rules](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Semantics.lean#L30-L94). Replay checks the generated files, without an equivalence theorem for emitted constraints, proof generation or verification. There are no local patches.



</details>

<details>
<summary>Lean standard assumptions</summary>

[Q1.1 inventory](../../../../build-parameters.json) records the full `Lean.collectAxioms` result for the declarations above. The cited declarations use the [intended relation](../property_1/Execution.lean#L17). This arithmetic result uses only the supplied values and the specified inequalities. No axioms were found.

No kernel axioms found.

</details>
