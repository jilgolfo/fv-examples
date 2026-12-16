# Trust boundary for allow_list extraction

[Proposition index](../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

Use a fresh u32 position, check array bounds and compare the selected field with item. This inventory checks the interface and generated definitions.

## Checked declaration

Compare [allow_list main](../src/main.nr#L2-L16) with [main](allow_list-0.0.0/Extracted/Main.lean#L10) and its [environment](allow_list-0.0.0/Extracted.lean#L9). [position](allow_list-0.0.0/Extracted/Main.lean#L18) uses [fresh](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Builtin/Basic.lean#L223-L243). This models the index choice and omits the search loop.

## Case analysis

The [replay](../../../helper/global/replay.py) regenerated the unpatched package and compiled the same Lean definitions. Argument order, types and return agree. No equivalence theorem was supplied.

## Circuit trust boundary

The verifier must bind public ABI values in the source order. No verifier was supplied.

<details>
<summary>Compiler assumptions</summary>

- [unresolved] [Lampe extraction](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/src/lean/generator.rs#L1087) and the Noir backend must preserve the [entry](../src/main.nr#L2). Compilation alone leaves this transfer open.
- [unresolved] The [environment](allow_list-0.0.0/Extracted.lean#L9) imports the [native checks](../../shared_proof_support/NATIVE.md#environment).

</details>

<details>
<summary>Lean standard assumptions</summary>

[resolved] The agent review accepts Lean's propositional extensionality, quotient soundness and classical choice in the imported types and builtin semantics. [Environment](allow_list-0.0.0/Extracted.lean#L9) uses all three. The declaration inventories from `Lean.collectAxioms` follow.

«allow_list-0.0.0::main» uses Classical.choice, Quot.sound, propext. «allow_list-0.0.0::position» uses Classical.choice, Quot.sound, propext.

</details>
