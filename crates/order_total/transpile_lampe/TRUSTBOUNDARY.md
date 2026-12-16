# Trust boundary for order_total extraction

[Proposition index](../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

Widen both u32 factors to u64 and compare their checked product with total. This inventory checks the interface and generated definitions.

## Checked declaration

Compare [order_total main](../src/main.nr#L2-L4) with [main](order_total-0.0.0/Extracted/Main.lean#L10) and its [environment](order_total-0.0.0/Extracted.lean#L9). 

## Case analysis

The [replay](../../../helper/global/replay.py) regenerated the unpatched package and compiled the same Lean definitions. Argument order, types and return agree. No equivalence theorem was supplied.

## Circuit trust boundary

The verifier must bind public ABI values in the source order. No verifier was supplied.

<details>
<summary>Compiler assumptions</summary>

- [unresolved] [Lampe extraction](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/src/lean/generator.rs#L1087) and the Noir backend must preserve the [entry](../src/main.nr#L2). Compilation alone leaves this transfer open.
- [unresolved] The [environment](order_total-0.0.0/Extracted.lean#L9) imports the [native checks](../../shared_proof_support/NATIVE.md#environment).

</details>

<details>
<summary>Lean standard assumptions</summary>

[resolved] The agent review accepts Lean's propositional extensionality, quotient soundness and classical choice in the imported types and builtin semantics. [Environment](order_total-0.0.0/Extracted.lean#L9) uses all three. The declaration inventories from `Lean.collectAxioms` follow.

«order_total-0.0.0::main» uses Classical.choice, Quot.sound, propext.

</details>
