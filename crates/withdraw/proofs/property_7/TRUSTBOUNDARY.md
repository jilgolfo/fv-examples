# Trust boundary for withdraw Q-shared.1 · Full completeness

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#combined)

## Claim

The completeness claim for `withdraw::main` uses the [`v001` translation](../../transpile_acir_lean/TRUSTBOUNDARY.md#case-analysis).

Every specification-valid pair has one compatible lower-side execution meeting every local obligation and returning the specified outputs.

$`S(x,w)\Rightarrow R^{\mathrm{lower}}(x,w)`$

The ideal requires the D2 recipient bound and the unary commitment equation.

## Case analysis

**Verified.** One compatible assignment exists for every ideal pair. The construction extends to every field recipient.

[Both local promises](theorem_7.lean#L12-L15) hold on one assignment. [Construction and reassembly](Extension.lean#L8-L42) preserve the secret and recipient and realize the unary hash, covering all 330 equations. The stronger [field result](Extension.lean#L44) uses only the commitment equation and therefore includes the entire canonical domain.

[Opcode equality and execution equivalence](../property_2/Block.lean#L42-L51) tie the proof to the [actual ABI relation](../../transpile_acir_lean/ABI.lean#L19-L32).

The [original entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) and [staged entry](../../patches/src/main_patch.nr#L7-L13) take a public field and use only the secret in [the unary hash](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L30). This realizes the [field equation](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L103-L110).

### Checked evidence

[`RLN.Withdraw.withdrawal_complete`](../property_7/theorem_7.lean#L16) takes an arbitrary public vector `v`, private vector `w` and only the stated premise `h` of [`Ideal v w`](../property_4/Statement.lean#L9-L14). This means a canonical address under D2 and the specified unary commitment. The lower assignment has exactly those public and private values.

## Circuit trust boundary

No additional mathematical premise enters the checked construction. The ideal predicates define the domain of completeness. The following checks apply to protocol use. No implementation of the external components is in the selected tree.

- **Recipient and commitment** · [unresolved]

  The verifier must check the [public pair](../../specification/SPECIFICATION.md#6-public-inputs) in order, compare the commitment to a live registration and bind the actual payout to that [recipient](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L99-L110). If [D2](../../specification/SPEC_DECISIONS.md#2-final-interpretations) applies, reject representatives outside the 160-bit interval before conversion.

- **Registry policy** · [unresolved]

  The contract must enforce the applicable [withdrawal or slashing rules](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/smart_contract.md#L44-L56), including timing, fee and removal. The arithmetic result alone does not establish authorization or protection against front-running.

See the [integration requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) for the entry.

<details>
<summary>Compiler assumptions</summary>

No compiler-generated axiom occurs in the checked declarations. [`withdrawal_complete`](../property_7/theorem_7.lean#L16) concerns the [patched build](../../specification/SPECIFICATION.md#compatibility-patches). Transferring its result to the original source or a deployment requires the [correspondence checks](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary).

- [`A-BYTES` and `A-ENCODING`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L81-L82) · [unresolved]

  The [relation](../../transpile_acir_lean/ABI.lean#L31-L32) uses the [certified program](../../transpile_acir_lean/Cert.lean#L362). Its checked encoding must be the one extracted and interpreted by the consumer.
- [`A-ABI`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L85) · [unresolved]

  The compiler and verifier must agree with the [input readers and public order](../../transpile_acir_lean/ABI.lean#L15-L29) for [the entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8).
- [`A-BACKEND`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L83-L89) · [unresolved]

  The argument uses a lower construction. To apply the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L19-L31) to Barretenberg 6.0.0, backend acceptance must imply upper acceptance, and lower acceptance must suffice for backend acceptance. No deployed verifier was checked.

</details>

<details>
<summary>Lean standard assumptions</summary>

This agent review accepts the standard axioms below and assumes [kernel correctness](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L80). The [replay check](../../../../shared_proof_support/helper/global/replay.py#L201-L222) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). Each line of the table groups declarations with identical dependencies. The paths below show how each standard axiom enters the principal results.

| Exact transitive axioms | Checked declarations |
| --- | --- |
| `propext`, `Classical.choice`, `Quot.sound` | [`RLN.Withdraw.withdrawal_complete`](theorem_7.lean#L16)<br>[`RLN.Withdraw.withdrawal_joint`](theorem_7.lean#L12)<br>[`RLN.Withdraw.construct`](Extension.lean#L19)<br>[`RLN.Withdraw.execute`](Extension.lean#L30)<br>[`RLN.Withdraw.field_complete`](Extension.lean#L44) |

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1608-L1615) · [resolved]

  Propositional extensionality lets the proof rewrite equivalent propositions.

  [`withdrawal_complete`](theorem_7.lean#L16) → [`withdrawal_joint`](theorem_7.lean#L12) → [`construct`](Extension.lean#L19) → `RLN.Call.builds` → `propext`

  [`withdrawal_joint`](theorem_7.lean#L12) → [`construct`](Extension.lean#L19) → `RLN.Call.builds` → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  Quotient soundness underlies function extensionality.

  [`withdrawal_complete`](theorem_7.lean#L16) → [`withdrawal_joint`](theorem_7.lean#L12) → [`construct`](Extension.lean#L19) → `RLN.Call.builds` → `forall_congr` → [`funext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L578-L592) → `Quot.sound`

  [`withdrawal_joint`](theorem_7.lean#L12) → [`construct`](Extension.lean#L19) → `RLN.Call.builds` → `forall_congr` → [`funext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L578-L592) → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L844-L865) · [resolved]

  Classical decidability uses choice, including in generated arithmetic and logical proof terms.

  [`withdrawal_complete`](theorem_7.lean#L16) → [`withdrawal_joint`](theorem_7.lean#L12) → [`construct`](Extension.lean#L19) → `commit` → `RLN.Poseidon.commitHash` → `RLN.Poseidon.commitHash._proof_6` → `RLN.Poseidon.add_zero_field` → `RLN.Poseidon.add_zero_field._proof_1_1` → [`Classical.byContradiction`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L137-L139) → [`Classical.propDecidable`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L81-L88) → `Classical.choice`

  [`withdrawal_joint`](theorem_7.lean#L12) → [`construct`](Extension.lean#L19) → `commit` → `RLN.Poseidon.commitHash` → `RLN.Poseidon.commitHash._proof_6` → `RLN.Poseidon.add_zero_field` → `RLN.Poseidon.add_zero_field._proof_1_1` → [`Classical.byContradiction`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L137-L139) → [`Classical.propDecidable`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L81-L88) → `Classical.choice`

</details>
