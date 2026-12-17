# Trust boundary for price_band · P2.2

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

Soundness. For every ABI assignment, $`R\Rightarrow 10000r\lt10000v+ra`$. Strict lower distance. Symbols use [§10](../../specification/SPECIFICATION.md#10-circuit-statement).

## Checked declaration

[Price.atLower](theorem_3.lean#L8) · [Price.lower](theorem_3.lean#L16) · [Price.lowerBound](theorem_3.lean#L23). The counterexample has no witness premises. Any accompanying execution bound takes acceptance as its premise.

## Case analysis

The lower price check admits equality at the exact distance limit. F3 · The order (10000, 100, 5, 9900, 100, 0, 1980) in ABI order lies exactly 100 units below the reference. Every other intended clause holds. This finding depends on the strict reading in D1. See [requirement](../../../../docs/specification.md#L33), [price_band main](../../src/main.nr#L3-L23) and [price_band translation](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10-L22). The extraction is unpatched. Distance on the lower side is at most the exact basis point limit.

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| Strict lower bound | not in the circuit | [Price.atLower](theorem_3.lean#L8) · [Price.lower](theorem_3.lean#L16) · [Price.lowerBound](theorem_3.lean#L23) | [price_band main](../../src/main.nr#L3-L23) | none found |
| Distance on the lower side is at most the exact basis point limit. | proved | [Price.atLower](theorem_3.lean#L8) · [Price.lower](theorem_3.lean#L16) · [Price.lowerBound](theorem_3.lean#L23) | [price_band main](../../src/main.nr#L3-L23) | not needed |

The checked counterexample refutes the original implication at assignment scope.

Refuted for v001. See the [entry characterization](../property_1/Execution.lean#L40) for both directions of the execution rule.

## Circuit trust boundary

No further mathematical premise. The [exchange verifier](../../../../docs/specification.md#L3) must bind the proof to the intended public reference, band and tick and the correct circuit. This downstream use is [unresolved]. No contract is supplied. A separate positive tick check would exclude zero ticks at integration. It is absent from the entry.

<details>
<summary>Compiler assumptions</summary>

- Source correspondence · [unresolved] Transferring this result from [price_band translation](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10-L22) to [price_band main](../../src/main.nr#L3-L23) relies on [Lampe extraction](https://github.com/PlanetMacro/lampe/tree/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/src), [Noir](https://github.com/noir-lang/noir/tree/74d6be658e1ad252f87943292ba09bdd4da80bd4/compiler) and the [execution rules](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Semantics.lean#L30-L94). Replay checks the generated files, without an equivalence theorem for emitted constraints, proof generation or verification. There are no local patches.

The generated [combined environment](../../transpile_lampe/price_band-0.0.0/Extracted.lean#L9-L10) includes [both ECDSA modules](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/stdlib/lampe/std-1.0.0-beta.14/Extracted.lean#L71-L72). Their [builtins](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Builtin/Crypto/Ecdsa.lean#L8-L18) reference curve generators and prime certificates. This introduces 102 native decisions. They require trust in Lean native compilation even though neither signature routine executes on this path. See the [full names and generating sites](../../transpile_lampe/TRUSTBOUNDARY.md#native-inventory).

</details>

<details>
<summary>Lean standard assumptions</summary>

[P2.2 inventory](../../../../build-parameters.json) records the full `Lean.collectAxioms` result for the declarations above. The execution proof uses the [entry characterization](../property_1/Execution.lean#L40) via [unique lookup](../property_1/Lookup.lean#L10-L36) and [sequencing](../../../../shared_proof_support/Execution.lean#L6-L21).

- `Classical.choice` · [resolved] Classical choice supports noncomputable instances and classical reasoning.
- `Quot.sound` · [resolved] Quotient equality supports extensional reasoning through Lean’s libraries.
- `propext` · [resolved] Propositional extensionality permits rewriting equivalent propositions.

</details>
