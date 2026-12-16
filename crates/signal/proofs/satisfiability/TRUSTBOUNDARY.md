# Trust boundary for signal satisfiability

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#9-formal-relation)

## Claim

This check uses the [`v001` translation](../../transpile_acir_lean/TRUSTBOUNDARY.md#case-analysis).

Secret 42, limit 4, message ID 3, siblings 1 through 16 and alternating directions 0 and 1 give an accepted assignment for x-coordinate 5 and external nullifier 9. The public vector includes y, root and nullifier. The claim is that there exists one pair of full ABI vectors satisfying R(x,w) on the lower side. It says nothing about other witnesses or authorization by a live registry.

## Case analysis

**Verified.** One full assignment succeeds on the lower side. This separate existence result makes no universal claim. The generated inputs were free to vary before this witness was chosen.

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| Public values and returns | proved | [`public_fixed`](Sample.lean#L20) | [signal main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) | not needed |
| All private inputs | proved | [`private_fixed`](Sample.lean#L21-L30) | [signal main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) and [helpers](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L24) | not needed |
| Lower acceptance of all 6,549 opcodes | proved | [`Witness.accepted`](Witness.lean#L5418-L5420) | [signal main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) and [helpers](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L24) | not needed |

### Checked evidence

[`RLN.Signal.satisfiable`](theorem.lean#L14-L15) has no hypotheses. [`Sample.valid`](Sample.lean#L32-L33) fixes both vectors in the [ABI relation](../../transpile_acir_lean/ABI.lean#L49-L50). No values were required in advance. Nargo 1.0.0 solved the [fixture](helper/global/Prover.toml) on the same staged sources. The [executable replay](../../../../shared_proof_support/helper/global/replay.py#L153-L184) reported acceptance on both sides. Lean independently checked [every group](Witness.lean#L5348-L5420) and [the public vector](Witness.lean#L5423-L5431) against the certified program. The 21 calls to unconstrained code supply candidate wires. Only constraints on their outputs enter the proof.

## Circuit trust boundary

- **Protocol use** · [unresolved]

  The registry must recognize the root and the application must authenticate the signal and epoch inputs before treating a sample as a message from a member. No registry or signal caller is present in the selected tree. This obligation applies only to downstream use. The Lean existence result has no external premise. See the [conditions and sources](../../specification/SPECIFICATION.md#12-external-verification-requirements).

<details>
<summary>Compiler assumptions</summary>

- `A-BYTES`, `A-ENCODING`, `A-ABI` and `A-BACKEND` · [unresolved]

  The [sample](Sample.lean#L32) refers to the [certified patched build](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary). Applying the result to source or a verifier depends on the [compiler, patch and backend correspondence](../../transpile_acir_lean/TRUSTBOUNDARY.md). The [lower-side semantics](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L14-L33) determine the model. There are no compiler-generated axioms. The witness generator supplies data alone.

</details>

<details>
<summary>Lean standard assumptions</summary>

[Replay](../../../../AGENTS.md#replay) compares `Lean.collectAxioms` with the [recorded inventories](../../../../build-parameters.json). This agent review accepts the two standard axioms below. [Kernel correctness](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L80) remains an assumption.

| Exact transitive axioms | Checked declarations |
| --- | --- |
| `propext`, `Quot.sound` | [`RLN.Signal.satisfiable`](theorem.lean#L14)<br>[`RLN.Signal.Sample.private_fixed`](Sample.lean#L21)<br>[`RLN.Signal.Sample.valid`](Sample.lean#L32)<br>[`crates.signal.proofs.satisfiability.Witness.accepted`](Witness.lean#L5418)<br>[`crates.signal.proofs.satisfiability.Witness.acceptsPublic`](Witness.lean#L5430) |
| `propext` | [`RLN.Signal.Sample.public_fixed`](Sample.lean#L20)<br>[`crates.signal.proofs.satisfiability.Witness.publicInputs_eq`](Witness.lean#L5426) |

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1612) · [resolved]

  All seven checked declarations depend on it. [`Witness.accepted`](Witness.lean#L5418) uses simplification in [`accepts_of_checkMain`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Opcode.lean#L91-L100). The [fixed ABI checks](Sample.lean#L20-L30) and [`publicInputs_eq`](Witness.lean#L5426) use [block lookup](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Witness.lean#L20-L27) and Lean's optional indexing.
- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  The [existence proof](theorem.lean#L14) and [`Sample.valid`](Sample.lean#L32) use [`Witness.accepted`](Witness.lean#L5418), also consumed by [`acceptsPublic`](Witness.lean#L5430). Its [acceptance lemma](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Opcode.lean#L91-L100) uses `forall_congr` and `funext`. The [private array equalities](Sample.lean#L21-L30) also use `funext`.

</details>
