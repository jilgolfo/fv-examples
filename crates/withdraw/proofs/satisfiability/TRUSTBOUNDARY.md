# Trust boundary for withdraw satisfiability

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#9-formal-relation)

## Claim

This check uses the [`v001` translation](../../transpile_acir_lean/TRUSTBOUNDARY.md#case-analysis).

Secret 42 and address 1234 give an accepted assignment. The public vector includes the address and the returned commitment. The claim is that there exists one pair of full ABI vectors satisfying R(x,w) on the lower side. It says nothing about other witnesses or authorization by a live registry.

## Case analysis

**Verified.** One full assignment succeeds on the lower side. This separate existence result makes no universal claim. The generated inputs were free to vary before this witness was chosen.

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| Public values and returns | proved | [`public_fixed`](Sample.lean#L16) | [withdraw main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) | not needed |
| All private inputs | proved | [`private_fixed`](Sample.lean#L17-L17) | [withdraw main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) | not needed |
| Lower acceptance of all 330 opcodes | proved | [`Witness.accepted`](Witness.lean#L131-L133) | [withdraw main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) | not needed |

### Checked evidence

[`RLN.Withdraw.satisfiable`](theorem.lean#L13-L14) has no hypotheses. [`Sample.valid`](Sample.lean#L19-L20) fixes both vectors in the [ABI relation](../../transpile_acir_lean/ABI.lean#L31-L32). No values were required in advance. Nargo 1.0.0 solved the [fixture](helper/global/Prover.toml) on the same staged sources. The [executable replay](../../../../shared_proof_support/helper/global/replay.py#L153-L184) reported acceptance on both sides. Lean independently checked [every group](Witness.lean#L123-L133) and [the public vector](Witness.lean#L136-L144) against the certified program. The witness contains no unconstrained call.

## Circuit trust boundary

- **Protocol use** · [unresolved]

  The verifier and registry must bind the public recipient and identify a live stake before paying out. Neither component is included in the selected tree. This obligation applies only to downstream use. The Lean existence result has no external premise. See the [conditions and sources](../../specification/SPECIFICATION.md#12-external-verification-requirements).

<details>
<summary>Compiler assumptions</summary>

- `A-BYTES`, `A-ENCODING`, `A-ABI` and `A-BACKEND` · [unresolved]

  The [sample](Sample.lean#L19) refers to the [certified patched build](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary). Applying the result to source or a verifier depends on the [compiler, patch and backend correspondence](../../transpile_acir_lean/TRUSTBOUNDARY.md). The [lower-side semantics](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L14-L33) determine the model. There are no compiler-generated axioms. The witness generator supplies data alone.

</details>

<details>
<summary>Lean standard assumptions</summary>

[Replay](../../../../AGENTS.md#replay) compares `Lean.collectAxioms` with the [recorded inventories](../../../../build-parameters.json). This agent review accepts the two standard axioms below. [Kernel correctness](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L80) remains an assumption.

| Exact transitive axioms | Checked declarations |
| --- | --- |
| `propext`, `Quot.sound` | [`RLN.Withdraw.satisfiable`](theorem.lean#L13)<br>[`RLN.Withdraw.Sample.valid`](Sample.lean#L19)<br>[`crates.withdraw.proofs.satisfiability.Witness.accepted`](Witness.lean#L131)<br>[`crates.withdraw.proofs.satisfiability.Witness.acceptsPublic`](Witness.lean#L143) |
| `propext` | [`RLN.Withdraw.Sample.public_fixed`](Sample.lean#L16)<br>[`RLN.Withdraw.Sample.private_fixed`](Sample.lean#L17)<br>[`crates.withdraw.proofs.satisfiability.Witness.publicInputs_eq`](Witness.lean#L139) |

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1612) · [resolved]

  All seven checked declarations depend on it. [`Witness.accepted`](Witness.lean#L131) uses simplification in [`accepts_of_checkMain`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Opcode.lean#L91-L100). The [fixed ABI checks](Sample.lean#L16-L17) and [`publicInputs_eq`](Witness.lean#L139) use [block lookup](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Witness.lean#L20-L27) and Lean's optional indexing.
- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  The [existence proof](theorem.lean#L13) and [`Sample.valid`](Sample.lean#L19) use [`Witness.accepted`](Witness.lean#L131), also consumed by [`acceptsPublic`](Witness.lean#L143). Its [acceptance lemma](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Opcode.lean#L91-L100) uses `forall_congr` and `funext`.

</details>
