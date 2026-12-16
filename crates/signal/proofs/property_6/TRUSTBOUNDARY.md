# Trust boundary for signal P6.1 · Share

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#p-6)

## Claim

For every upper-accepted ABI pair, the share is the secret plus the slope times the signal coordinate, with the full ID in the slope.

$`R^{\mathrm{upper}}(x,w)\Rightarrow y=s+H_3(s,e,m)u`$

## Checked declaration

**Verified.** [`RLN.Signal.share_sound`](../property_6/theorem_6.lean#L11) takes arbitrary public and private vectors `v` and `w`. Its only hypothesis `h` is upper acceptance of the same pair. No direction, width or order assumption narrows the input domain.

## Case analysis

[The coefficient](../property_6/Share.lean#L13) at wire 4704 uses wires 0, 36 and 2, including the original ID. [The final equation](../property_6/Share.lean#L7-L21) fixes wire 37 modulo the scalar modulus. It also holds at coordinate zero, when the result equals the secret. No premise requires a nonzero coordinate, an in-range ID or a particular external nullifier.

[Opcode equality and execution equivalence](../property_8/Binding.lean#L55-L61) tie the proof to the [actual ABI relation](../../transpile_acir_lean/ABI.lean#L33-L50). The [source operation](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) uses the [Poseidon convention](../../specification/SPECIFICATION.md#32-poseidon) from decision D1.

## Circuit trust boundary

The theorem has no additional mathematical premise.

- **[Protocol use](../../specification/SPECIFICATION.md#12-external-verification-requirements)** · [unresolved]

  The application must authenticate the root, bind the message and context to the public pair and apply its nullifier policy. No caller or verifier evidence is in scope. These checks cannot substitute for binding the original private counter values to their domains.

<details>
<summary>Compiler assumptions</summary>

- `A-BYTES`, `A-ENCODING`, `A-ABI` and `A-BACKEND` · [unresolved]

  [`share_sound`](../property_6/theorem_6.lean#L11) uses the [certified program](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary) and the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L14-L33). Source equivalence, the compatibility changes and backend correspondence matter when transferring this result. No compiler-generated axioms were found.

</details>

<details>
<summary>Lean standard assumptions</summary>

[Replay](../../../../AGENTS.md#replay) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). This agent review accepts the standard axioms used by the theorem. The following dependency paths show one route per axiom.

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1612) · [resolved]

  [`share_sound`](../property_6/theorem_6.lean#L11) → `accepted_iff` → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  [`share_sound`](../property_6/theorem_6.lean#L11) → `accepted_iff` → `code_run` → `levels_run` → `forall_congr` → `funext` → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L865) · [resolved]

  [`share_sound`](../property_6/theorem_6.lean#L11) → `share_output` → `share_iff` → `share_iff._proof_1_2` → `Lean.Grind.of_eq_eq_true` → `Classical.propDecidable` → `Classical.choice`

</details>
