# Trust boundary for price_band · Q-shared.1

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

Completeness. For every ABI assignment, $`S\Rightarrow R`$. Accept every valid order. Symbols use [§10](../../specification/SPECIFICATION.md#10-circuit-statement).

## Checked declaration

[Price.refused](theorem_12.lean#L12) · [Price.exactDomain](theorem_12.lean#L16) · [Price.complete](theorem_12.lean#L30). The counterexample has no witness premises. The domain statement, where given, assumes the intended relation.

## Case analysis

The strict upper check after rounding down can exclude an interior price. F4 · No successful execution exists at (101, 100, 1, 102, 1, 100, 102). Among valid assignments exactly those below reference plus whole width are accepted. Width zero makes the implemented interval empty, even when the exact positive radius admits the reference. See [requirement](../../../../docs/specification.md#L33), [price_band main](../../src/main.nr#L3-L23) and [price_band translation](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10-L22). The extraction is unpatched. A valid assignment succeeds exactly below reference plus whole width.

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| All valid upper prices | not in the circuit | [Price.refused](theorem_12.lean#L12) · [Price.exactDomain](theorem_12.lean#L16) · [Price.complete](theorem_12.lean#L30) | [price_band main](../../src/main.nr#L3-L23) | none found |
| A valid assignment succeeds exactly below reference plus whole width. | proved | [Price.refused](theorem_12.lean#L12) · [Price.exactDomain](theorem_12.lean#L16) · [Price.complete](theorem_12.lean#L30) | [price_band main](../../src/main.nr#L3-L23) | not needed |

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

[Q-shared.1 inventory](../../../../build-parameters.json) records the full `Lean.collectAxioms` result for the declarations above. The cited declarations use the [intended relation](../property_1/Execution.lean#L48). The execution proof uses the [entry characterization](../property_1/Execution.lean#L40) via [unique lookup](../property_1/Lookup.lean#L10-L36) and [sequencing](../../../../shared_proof_support/Execution.lean#L6-L21).

- `Classical.choice` · [resolved] Classical choice supports noncomputable instances and classical reasoning.
- `Quot.sound` · [resolved] Quotient equality supports extensional reasoning through Lean’s libraries.
- `propext` · [resolved] Propositional extensionality permits rewriting equivalent propositions.

</details>
