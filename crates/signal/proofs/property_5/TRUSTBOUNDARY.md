# Trust boundary for signal P5.1 · Strict counter order

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#p-5)

## Claim

For every upper-accepted ABI pair, the full message ID is strictly below the full user limit.

$`R^{\mathrm{upper}}(x,w)\Rightarrow [m]\lt [L]`$

## Checked declaration

[`RLN.Signal.fullOrder_refuted`](theorem_5.lean#L12) proves the negation with no hypotheses. The [lower execution](../property_3/Counterexample.lean#L34) fixes the complete original ABI pair. [Lower implies upper](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Proofs/SemRun.lean#L108-L116) supplies the same accepted pair for soundness. This is an assignment-level result about the certified patched build.

## Case analysis

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| The full message ID is strictly below the full user limit. | not in the circuit | [refutation](../property_5/theorem_5.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [less_than](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) | none found |

**The full ID can exceed the limit.** On ID 2³² + 3 and limit 4, the original representatives have the opposite order from the low 32 bits. P3 and P5 fail together.

The [entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L40) accepts two full fields. The [comparison helper](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) casts both to `u32` and checks the resulting values. Neither the [patched caller](../../patches/src/main_patch.nr#L20-L46) nor the [patched helper](../../patches/src/utils_patch.nr#L26-L31) adds a bound on either original. The hash import and path index changes do not affect these casts. The [certified comparison](../../transpile_acir_lean/Cert/P3.lean#L1271-L1296) uses wires 4430 and 4436 after separate decompositions of 2 and 1. The [reference](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L41-L57) applies the width and strict order to the numbers themselves. The [limit in the leaf and ID in the share](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L24-L39) remain full fields. The commitment and nullifier calculations do not require that the original values fit the comparator width.

The [input](../property_3/helper/global/Prover.toml) changes one supplied coordinate from the [honest case](../satisfiability/helper/global/Prover.toml). Nargo produced the [witness](../property_3/Witness.lean#L5418). Both executable checks passed. Lean checked [acceptance and the relevant predicates](../property_3/Counterexample.lean#L34-L43) on that same assignment. The original soundness claim is disproven. No conclusion about a live service follows from this example.

## Circuit trust boundary

The Lean negation needs no external premise. The following condition concerns protocol use.

- **Counter domain** · [unresolved]

  The proof relation must bind the full private ID to its range for the strict interpretation. An issuer can constrain the limit at registration if authenticated membership binds that same full limit. Neither the caller nor an enforcement proof is in scope. The verifier sees the [public vector](../../specification/SPECIFICATION.md#6-public-inputs), without either counter. A convention in an honest witness generator cannot guarantee the original implication.

<details>
<summary>Compiler assumptions</summary>

- `A-BYTES`, `A-ENCODING`, `A-ABI` and `A-BACKEND` · [unresolved]

  The [lower witness](../property_3/Counterexample.lean#L34) uses the [certified program](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary) and the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L14-L33). Source equivalence, the compatibility changes and backend correspondence matter when transferring this result. The executor supplies data. No compiler-generated axioms were found.

</details>

<details>
<summary>Lean standard assumptions</summary>

[Replay](../../../../AGENTS.md#replay) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). This agent review accepts the two standard axioms used by the [negation](theorem_5.lean#L12). See also the [honest witness inventory](../satisfiability/TRUSTBOUNDARY.md#circuit-trust-boundary).

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1612) · [resolved]

  [`Witness.accepted`](../property_3/Witness.lean#L5418) depends on simplification in [`accepts_of_checkMain`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Opcode.lean#L91-L100). The [public values](../property_3/Witness.lean#L5426) use [block lookup](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Witness.lean#L20-L27).
- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  The [upper case](../property_3/Counterexample.lean#L37) imports the [certified witness](../property_3/Witness.lean#L5418) and uses the [acceptance lemma](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Opcode.lean#L91-L100). The [private vector equality](../property_3/Counterexample.lean#L23-L32) uses `funext` to fix both arrays.

</details>
