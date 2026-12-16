# Trust boundary for signal Q2.1 · Commitments and Merkle root

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#q-2)

## Claim

For every specification-valid ABI pair, construct a lower-accepted extension. Realize the identity and rate hashes and the entire ordered path, returning the specified root.

$`S(x,w)\Rightarrow\exists t,\ \mathrm{Run}^{\mathrm{lower}}(x,w,t)\land Q_2(x,w,t)`$\n\n$`t_{38}=r=r_{16}\text{ with the rate leaf and all path hashes.}`$

## Checked declaration

**Verified.** [`RLN.Signal.path_complete`](../property_10/theorem_10.lean#L16) takes an arbitrary public vector `v`, private vector `w` and only the stated premise `h` of [`Ideal v w`](../property_8/Statement.lean#L29-L31). This means binary directions, both original 32-bit bounds, strict order and all three output equations. The lower assignment has exactly those public and private values.

## Case analysis

The [prefix equality](theorem_10.lean#L12-L14) covers the rate leaf at length zero and the public root at length sixteen. The [extension](../property_9/Path.lean#L59) builds all ordered pairs while retaining the prior wires. [Q2](../property_16/Intervals.lean#L43-L45) includes the unary and rate hashes, all path hashes and the final link to wire 38.

[Opcode equality and execution equivalence](../property_8/Binding.lean#L55-L61) tie the proof to the [actual ABI relation](../../transpile_acir_lean/ABI.lean#L33-L50). [One construction](../property_16/Joint.lean#L38) realizes all seven local predicates on that execution. The [source operation](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) uses the [Poseidon convention](../../specification/SPECIFICATION.md#32-poseidon) from decision D1.

## Circuit trust boundary

The theorem has no additional mathematical premise.

- **[Protocol use](../../specification/SPECIFICATION.md#12-external-verification-requirements)** · [unresolved]

  The application must authenticate the root, bind the message and context to the public pair and apply its nullifier policy. No caller or verifier evidence is in scope. These checks cannot substitute for binding the original private counter values to their domains.

<details>
<summary>Compiler assumptions</summary>

- `A-BYTES`, `A-ENCODING`, `A-ABI` and `A-BACKEND` · [unresolved]

  [`path_complete`](../property_10/theorem_10.lean#L16) uses the [certified program](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary) and the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L14-L33). Source equivalence, the compatibility changes and backend correspondence matter when transferring this result. No compiler-generated axioms were found.

</details>

<details>
<summary>Lean standard assumptions</summary>

[Replay](../../../../AGENTS.md#replay) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). This agent review accepts the standard axioms used by the theorem. The following dependency paths show one route per axiom.

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1612) · [resolved]

  [`path_complete`](../property_10/theorem_10.lean#L16) → `accepted_iff` → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  [`path_complete`](../property_10/theorem_10.lean#L16) → `path_prefix` → `List.foldl_append` → `List.foldlM_append` → `funext` → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L865) · [resolved]

  [`path_complete`](../property_10/theorem_10.lean#L16) → `path_prefix` → `leaf_output` → `cancel_offset` → `cancel_offset._proof_1_1` → `Classical.byContradiction` → `Classical.propDecidable` → `Classical.choice`

</details>
