# Trust boundary for signal Q5.1 · Strict counter order

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#q-5)

## Claim

For every specification-valid ABI pair, construct a lower-accepted extension. Realize the exact comparison residual with a zero high part.

$`S(x,w)\Rightarrow\exists t,\ \mathrm{Run}^{\mathrm{lower}}(x,w,t)\land Q_5(x,w,t)`$\n\n$`t_{4441}=0,\ [t_{4442}]=B+[m]-[L]`$

## Checked declaration

**Verified.** [`RLN.Signal.order_complete`](../property_13/theorem_13.lean#L12) takes an arbitrary public vector `v`, private vector `w` and only the stated premise `h` of [`Ideal v w`](../property_8/Statement.lean#L29-L31). This means binary directions, both original 32-bit bounds, strict order and all three output equations. The lower assignment has exactly those public and private values.

## Case analysis

[Strict unsigned order](../property_11/Wide.lean#L61) puts the residual between 1 and 2³² − 1 inclusive. [Building the counters](Counters.lean#L25) satisfies both decompositions and the final comparison on those very remainders. [Q5](../property_16/Intervals.lean#L50-L51) has zero high part and the exact residual. Equality is outside the stated domain.

[Opcode equality and execution equivalence](../property_8/Binding.lean#L55-L61) tie the proof to the [actual ABI relation](../../transpile_acir_lean/ABI.lean#L33-L50). [One construction](../property_16/Joint.lean#L38) realizes all seven local predicates on that execution. The [source operation](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) uses the [Poseidon convention](../../specification/SPECIFICATION.md#32-poseidon) from decision D1.

## Circuit trust boundary

The theorem has no additional mathematical premise.

- **[Protocol use](../../specification/SPECIFICATION.md#12-external-verification-requirements)** · [unresolved]

  The application must authenticate the root, bind the message and context to the public pair and apply its nullifier policy. No caller or verifier evidence is in scope. These checks cannot substitute for binding the original private counter values to their domains.

<details>
<summary>Compiler assumptions</summary>

- `A-BYTES`, `A-ENCODING`, `A-ABI` and `A-BACKEND` · [unresolved]

  [`order_complete`](../property_13/theorem_13.lean#L12) uses the [certified program](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary) and the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L14-L33). Source equivalence, the compatibility changes and backend correspondence matter when transferring this result. No compiler-generated axioms were found.

</details>

<details>
<summary>Lean standard assumptions</summary>

[Replay](../../../../AGENTS.md#replay) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). This agent review accepts the standard axioms used by the theorem. The following dependency paths show one route per axiom.

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1612) · [resolved]

  [`order_complete`](../property_13/theorem_13.lean#L12) → `realize` → `joint_of_execution` → `accepted_iff` → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  [`order_complete`](../property_13/theorem_13.lean#L12) → `realize` → `realize_residues` → `construct` → `original` → `funext` → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L865) · [resolved]

  [`order_complete`](../property_13/theorem_13.lean#L12) → `realize` → `joint_of_execution` → … → `less_sound._proof_1_1` → `Classical.byContradiction` → `Classical.propDecidable` → `Classical.choice`

</details>
