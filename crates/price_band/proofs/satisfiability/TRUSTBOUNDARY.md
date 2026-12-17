# Trust boundary for price_band · satisfiability

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

For every Lampe prime, including the BN254 scalar field, there exist public x and private w such that R(x,w) returns unit successfully from empty state. There are no fixed inputs.

## Checked declaration

[Price.satisfiable](theorem.lean#L12) uses [Price.sample](Sample.lean#L13-L14) and [Price.R](Sample.lean#L7-L10) in the generated environment. The field is arbitrary. No witness hypotheses.

## Case analysis

The public and private vectors (10000, 100, 5) and (10050, 100, 0, 2010) come from [Prover.toml](../../Prover.toml). Lean checked [price_band translation](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10-L22) by constructing the entry call, threading [successful lets](../../../../shared_proof_support/satisfiability/Steps.lean#L6-L15) and checking every comparison, arithmetic guard and assertion. The final state is empty. This establishes existence only.

## Circuit trust boundary

The [exchange verifier](../../../../docs/specification.md#L3) must bind the proof to the intended public reference, band and tick and the correct circuit. This downstream use is [unresolved]. No contract is supplied. A separate positive tick check would exclude zero ticks at integration. It is absent from the entry.

<details>
<summary>Compiler assumptions</summary>

- Source correspondence · [unresolved] Transferring this result from [price_band translation](../../transpile_lampe/price_band-0.0.0/Extracted/Main.lean#L10-L22) to [price_band main](../../src/main.nr#L3-L23) relies on [Lampe extraction](https://github.com/PlanetMacro/lampe/tree/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/src), [Noir](https://github.com/noir-lang/noir/tree/74d6be658e1ad252f87943292ba09bdd4da80bd4/compiler) and the [execution rules](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Semantics.lean#L30-L94). Replay checks the generated files, without an equivalence theorem for emitted constraints, proof generation or verification. There are no local patches.

The generated [combined environment](../../transpile_lampe/price_band-0.0.0/Extracted.lean#L9-L10) includes [both ECDSA modules](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/stdlib/lampe/std-1.0.0-beta.14/Extracted.lean#L71-L72). Their [builtins](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Builtin/Crypto/Ecdsa.lean#L8-L18) reference curve generators and prime certificates. This introduces 102 native decisions. They require trust in Lean native compilation even though neither signature routine executes on this path. See the [full names and generating sites](../../transpile_lampe/TRUSTBOUNDARY.md#native-inventory).

</details>

<details>
<summary>Lean standard assumptions</summary>

[satisfiability inventory](../../../../build-parameters.json) records the full `Lean.collectAxioms` result for the declarations above. [Price.satisfiable](theorem.lean#L12) inherits these through the [generated entry and combined environment](Sample.lean#L7-L10), including the frame and consequence proofs in [pure builtins](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Builtin/Basic.lean#L145-L171).

- `Classical.choice` · [resolved] Classical choice supports noncomputable instances and classical reasoning.
- `Quot.sound` · [resolved] Quotient equality supports extensional reasoning through Lean’s libraries.
- `propext` · [resolved] Propositional extensionality permits rewriting equivalent propositions.

</details>
