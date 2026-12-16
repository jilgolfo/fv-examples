# Trust boundary for signal P1.1 · Path directions

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#p-1)

## Claim

For every upper-accepted ABI pair, every original direction field is zero or one.

$`R^{\mathrm{upper}}(x,w)\Rightarrow \forall i\lt16,\ d_i\in\{0,1\}`$

## Checked declaration

[`RLN.Signal.directions_refuted`](theorem_1.lean#L12) proves the negation with no hypotheses. The [lower execution](../property_1/Counterexample.lean#L34) fixes the complete original ABI pair. [Lower implies upper](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Proofs/SemRun.lean#L108-L116) supplies the same accepted pair for soundness. This is an assignment-level result about the certified patched build.

## Case analysis

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| Every original direction field is zero or one. | not in the circuit | [refutation](../property_1/theorem_1.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [compute_merkle_root](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) | none found |

**Direction 2 takes the same branch as 0.** A direction equal to 2 has the same five public values as the honest zero at level 0. Only P1 fails.

The [caller](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L29) provides sixteen fields. The [helper](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) tests equality to one and uses that Boolean for both indices. No check restricts the supplied field to the two values specified by the [Merkle path description](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L28-L35). The [patched helper](../../patches/src/utils_patch.nr#L10-L23) widens the derived Boolean indices from 8 to 32 bits and retains the equality. Both widths represent zero and one exactly. The [first certified selector](../../transpile_acir_lean/Cert/P2.lean#L665-L672) tests wire 19 and reads with wire 494 and its complement. The example changes the encoding and leaves the public root unchanged.

The [input](../property_1/helper/global/Prover.toml) changes one supplied coordinate from the [honest case](../satisfiability/helper/global/Prover.toml). Nargo produced the [witness](../property_1/Witness.lean#L5418). Both executable checks passed. Lean checked [acceptance and the relevant predicates](../property_1/Counterexample.lean#L34-L43) on that same assignment. The original soundness claim is disproven. No conclusion about a live service follows from this example.

## Circuit trust boundary

The Lean negation needs no external premise. The following condition concerns protocol use.

- **Path encoding** · [unresolved]

  If the original private direction encoding matters, the proof relation must constrain it or separately bind evidence of that constraint. An external root check cannot distinguish the two paths in this example. The registry must still authenticate the root for protocol use. No such verifier is in scope.

<details>
<summary>Compiler assumptions</summary>

- `A-BYTES`, `A-ENCODING`, `A-ABI` and `A-BACKEND` · [unresolved]

  The [lower witness](../property_1/Counterexample.lean#L34) uses the [certified program](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary) and the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L14-L33). Source equivalence, the compatibility changes and backend correspondence matter when transferring this result. The executor supplies data. No compiler-generated axioms were found.

</details>

<details>
<summary>Lean standard assumptions</summary>

[Replay](../../../../AGENTS.md#replay) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). This agent review accepts the two standard axioms used by the [negation](theorem_1.lean#L12). See also the [honest witness inventory](../satisfiability/TRUSTBOUNDARY.md#circuit-trust-boundary).

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1612) · [resolved]

  [`Witness.accepted`](../property_1/Witness.lean#L5418) depends on simplification in [`accepts_of_checkMain`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Opcode.lean#L91-L100). The [public values](../property_1/Witness.lean#L5426) use [block lookup](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Witness.lean#L20-L27).
- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  The [upper case](../property_1/Counterexample.lean#L37) imports the [certified witness](../property_1/Witness.lean#L5418) and uses the [acceptance lemma](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Opcode.lean#L91-L100). The [private vector equality](../property_1/Counterexample.lean#L23-L32) uses `funext` to fix both arrays.

</details>
