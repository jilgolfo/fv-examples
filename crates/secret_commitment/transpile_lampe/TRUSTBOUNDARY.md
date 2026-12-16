# Trust boundary for secret_commitment extraction

[Proposition index](../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../specification/SPECIFICATION.md#10-circuit-statement)

## Claim

Call the standard BLAKE3 wrapper at length 32 and return its 32 bytes. This inventory checks the interface and generated definitions.

## Checked declaration

Compare [secret_commitment main](../src/main.nr#L2-L4) with [main](secret_commitment-0.0.0/Extracted/Main.lean#L10) and its [environment](secret_commitment-0.0.0/Extracted.lean#L9). The [standard wrapper](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/stdlib/lampe/std-1.0.0-beta.14/Extracted/Hash/Mod.lean#L15-L21) sees [false](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Builtin/Runtime.lean#L10) and uses the [hash rule](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Builtin/Crypto/Blake3.lean#L8-L10).

## Case analysis

The [replay](../../../helper/global/replay.py) regenerated the unpatched package and compiled the same Lean definitions. Argument order, types and return agree. No equivalence theorem was supplied.

## Circuit trust boundary

The verifier must bind public ABI values in the source order. No verifier was supplied.

<details>
<summary>Compiler assumptions</summary>

- [unresolved] [Lampe extraction](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/src/lean/generator.rs#L1087) and the Noir backend must preserve the [entry](../src/main.nr#L2). Compilation alone leaves this transfer open.
- [unresolved] The [environment](secret_commitment-0.0.0/Extracted.lean#L9) imports the [native checks](../../shared_proof_support/NATIVE.md#environment).

</details>

<details>
<summary>Lean standard assumptions</summary>

[resolved] The agent review accepts Lean's propositional extensionality, quotient soundness and classical choice in the imported types and builtin semantics. [Environment](secret_commitment-0.0.0/Extracted.lean#L9) uses all three. The declaration inventories from `Lean.collectAxioms` follow.

«secret_commitment-0.0.0::main» uses Classical.choice, Quot.sound, propext. «std-1.0.0-beta.14::hash::blake3» uses Classical.choice, Quot.sound, propext.

</details>
