# Trust boundary for signal Q3.1 · Message ID width

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#q-3)

## Claim

For every specification-valid ABI pair, construct a lower-accepted extension. Realize the first cast with zero high part and the original message ID as residue.

$`S(x,w)\Rightarrow\exists t,\ \mathrm{Run}^{\mathrm{lower}}(x,w,t)\land Q_3(x,w,t)`$\n\n$`t_{4429}=0,\ t_{4430}=m`$

## Checked declaration

**Verified.** [`RLN.Signal.id_complete`](../property_11/theorem_11.lean#L12) takes an arbitrary public vector `v`, private vector `w` and only the stated premise `h` of [`Ideal v w`](../property_8/Statement.lean#L29-L31). This means binary directions, both original 32-bit bounds, strict order and all three output equations. The lower assignment has exactly those public and private values.

## Case analysis

The [wide decomposition](Wide.lean#L11-L60) handles the last, shorter interval below the scalar modulus. The [counter construction](../property_13/Counters.lean#L25) supplies the required checks. Under the ideal ID bound, [the first quotient vanishes and the remainder equals the original ID](../property_16/Joint.lean#L19-L24). [Q3](../property_16/Intervals.lean#L46-L47) pins both wires, including for ID zero.

[Opcode equality and execution equivalence](../property_8/Binding.lean#L55-L61) tie the proof to the [actual ABI relation](../../transpile_acir_lean/ABI.lean#L33-L50). [One construction](../property_16/Joint.lean#L38) realizes all seven local predicates on that execution. The [source operation](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) uses the [Poseidon convention](../../specification/SPECIFICATION.md#32-poseidon) from decision D1.

## Circuit trust boundary

The theorem has no additional mathematical premise.

- **[Protocol use](../../specification/SPECIFICATION.md#12-external-verification-requirements)** · [unresolved]

  The application must authenticate the root, bind the message and context to the public pair and apply its nullifier policy. No caller or verifier evidence is in scope. These checks cannot substitute for binding the original private counter values to their domains.

<details>
<summary>Compiler assumptions</summary>

- `A-BYTES`, `A-ENCODING`, `A-ABI` and `A-BACKEND` · [unresolved]

  [`id_complete`](../property_11/theorem_11.lean#L12) uses the [certified program](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary) and the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L14-L33). Source equivalence, the compatibility changes and backend correspondence matter when transferring this result. No compiler-generated axioms were found.

</details>

<details>
<summary>Lean standard assumptions</summary>

[Replay](../../../../AGENTS.md#replay) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). This agent review accepts the standard axioms used by the theorem. The following dependency paths show one route per axiom.

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1612) · [resolved]

  [`id_complete`](../property_11/theorem_11.lean#L12) → `realize` → `joint_of_execution` → `accepted_iff` → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  [`id_complete`](../property_11/theorem_11.lean#L12) → `realize` → `realize_residues` → `construct` → `original` → `funext` → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L865) · [resolved]

  [`id_complete`](../property_11/theorem_11.lean#L12) → `realize` → `joint_of_execution` → … → `less_sound._proof_1_1` → `Classical.byContradiction` → `Classical.propDecidable` → `Classical.choice`

</details>
