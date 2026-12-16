# Trust boundary for signal Q-shared.1 · Full completeness

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#combined)

## Claim

Every specification-valid pair has one compatible lower-side execution meeting every local obligation and returning the specified outputs.

$`S(x,w)\Rightarrow R^{\mathrm{lower}}(x,w)`$

## Checked declaration

**Verified.** [`RLN.Signal.signal_complete`](../property_16/theorem_16.lean#L17) takes an arbitrary public vector `v`, private vector `w` and only the stated premise `h` of [`Ideal v w`](../property_8/Statement.lean#L29-L31). This means binary directions, both original 32-bit bounds, strict order and all three output equations. The lower assignment has exactly those public and private values.

## Case analysis

[One assignment](theorem_16.lean#L12-L15) satisfies every local condition simultaneously. The [construction](Construct.lean#L26) allocates successive groups of wires without overwriting earlier values. The [realization](Joint.lean#L9-L41) uses the ideal bounds to identify both residues with the original inputs and pins the same slope for both outputs. [Reassembly](Intervals.lean#L57) covers all 6,549 opcodes with memory determined by the actual prefix. No excluded valid pairs or incompatible choices remain.

[Opcode equality and execution equivalence](../property_8/Binding.lean#L55-L61) tie the proof to the [actual ABI relation](../../transpile_acir_lean/ABI.lean#L33-L50). The [source operation](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) uses the [Poseidon convention](../../specification/SPECIFICATION.md#32-poseidon) from decision D1.

## Circuit trust boundary

The theorem has no additional mathematical premise.

- **[Protocol use](../../specification/SPECIFICATION.md#12-external-verification-requirements)** · [unresolved]

  The application must authenticate the root, bind the message and context to the public pair and apply its nullifier policy. No caller or verifier evidence is in scope. These checks cannot substitute for binding the original private counter values to their domains.

<details>
<summary>Compiler assumptions</summary>

- `A-BYTES`, `A-ENCODING`, `A-ABI` and `A-BACKEND` · [unresolved]

  [`signal_complete`](../property_16/theorem_16.lean#L17) uses the [certified program](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary) and the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L14-L33). Source equivalence, the compatibility changes and backend correspondence matter when transferring this result. No compiler-generated axioms were found.

</details>

<details>
<summary>Lean standard assumptions</summary>

[Replay](../../../../AGENTS.md#replay) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). This agent review accepts the standard axioms used by the theorem. The following dependency paths show one route per axiom.

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1612) · [resolved]

  [`signal_complete`](../property_16/theorem_16.lean#L17) → `signal_joint` → `realize` → `joint_of_execution` → `accepted_iff` → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  [`signal_complete`](../property_16/theorem_16.lean#L17) → `signal_joint` → `realize` → `realize_residues` → `construct` → `original` → `funext` → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L865) · [resolved]

  [`signal_complete`](../property_16/theorem_16.lean#L17) → `signal_joint` → `realize` → … → `less_sound._proof_1_1` → `Classical.byContradiction` → `Classical.propDecidable` → `Classical.choice`

</details>
