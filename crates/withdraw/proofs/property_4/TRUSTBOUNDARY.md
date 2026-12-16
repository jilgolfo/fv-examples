# Trust boundary for withdraw P-shared.2 · Full soundness

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#combined)

## Claim

The soundness claim for `withdraw::main` uses the [`v001` translation](../../transpile_acir_lean/TRUSTBOUNDARY.md#case-analysis).

Every upper-accepted pair meets the entire ideal relation on the same public and private values.

$`R^{\mathrm{upper}}(x,w)\Rightarrow S(x,w)`$

## Case analysis

**WDR-01 · The public field can exceed the strict recipient bound.** The [withdrawal entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) preserves the complete recipient. It does not impose [D2](../../specification/SPEC_DECISIONS.md#2-final-interpretations). The [checked assignment](../property_1/Counterexample.lean#L13-L30) accepts 2¹⁶⁰ + 1234 with the same secret and commitment as the sample at 1234. This disproves the canonical encoding requirement and the strict conjunction. The [reference field equation](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L103-L110) holds for every accepted pair.

**Consequence.** A downstream conversion that silently drops high bits could treat distinct public fields as one address. Check the exact recipient before payout and enforce the agreed encoding before conversion. These results concern distinct public instances. They do not establish that an existing proof can be redirected.

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| [P1](../../specification/SPECIFICATION.md#p-1) · The original public recipient is a canonical 160-bit address under decision D2. | not in the circuit | [refutation](../property_1/theorem_1.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) | none found |
| [P2](../../specification/SPECIFICATION.md#p-2) · The identity commitment is the unary hash of the supplied secret for every public recipient. | proved | [proof](../property_2/theorem_2.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) · [Poseidon](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L40) | not needed |

The [withdrawal entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) takes a public field and hashes only the secret. No range test enforces [D2](../../specification/SPEC_DECISIONS.md#2-final-interpretations). The [protocol text](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L99-L110) describes a field denoting an ETH recipient without a bit rule. The [patch](../../patches/src/main_patch.nr#L4-L13) changes the hash import, leaving the operand and recipient untouched. The [certificate](../../transpile_acir_lean/Cert.lean#L349-L354) and [ABI](../../transpile_acir_lean/ABI.lean#L24-L29) retain the address as a public slot. [All 330 constraints](../property_2/Block.lean#L42-L52) form the unary hash. [Arbitrary replacement](../property_3/theorem_3.lean#L13) gives an extension for any recipient. Two assignments with different public values do not demonstrate changing the recipient of an existing proof or transaction.

### Checked evidence

[`RLN.Withdraw.withdrawIdeal_refuted`](../property_4/theorem_4.lean#L12) proves the negation with no hypotheses. The [lower execution](../property_1/Counterexample.lean#L21) fixes the complete original ABI pair. [Lower implies upper](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Proofs/SemRun.lean#L108-L116) supplies the same accepted pair for soundness. This is an assignment-level result for the certified patched build.

The [input](../property_1/helper/global/Prover.toml) changes one supplied coordinate from the [honest case](../satisfiability/helper/global/Prover.toml). Nargo produced the [witness](../property_1/Witness.lean#L131). The [executor replay](../../../../shared_proof_support/helper/global/replay.py#L153-L184) reported both sides accepted. Lean checked [acceptance and the relevant predicates](../property_1/Counterexample.lean#L21-L30) on that same assignment. This refutes the original claim. The width violation is visible in the public field itself. There is no claim about how a deployed application would handle it.

**What follows from acceptance.** [`withdrawal_sound`](../property_4/theorem_4.lean#L19) combines public placement, the commitment and a fresh extension for any field recipient. [`withdrawal_exact`](../property_4/theorem_4.lean#L28) proves that acceptance on either side is equivalent to the [commitment equation](../property_4/Statement.lean#L11-L13) alone. There is no address premise. The [results table](../../specification/SPEC_DECISIONS.md#3-results-and-limits) keeps the original condition and the proved guarantee side by side.

## Circuit trust boundary

No additional mathematical premise enters the checked negation or the upper-side implication for the weaker statement. The following checks apply to protocol use. No implementation of the external components is in the selected tree.

- **Recipient and commitment** · [unresolved]

  The verifier must check the [public pair](../../specification/SPECIFICATION.md#6-public-inputs) in order, compare the commitment to a live registration and bind the actual payout to that [recipient](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L99-L110). If [D2](../../specification/SPEC_DECISIONS.md#2-final-interpretations) applies, reject representatives outside the 160-bit interval before conversion.

- **Registry policy** · [unresolved]

  The contract must enforce the applicable [withdrawal or slashing rules](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/smart_contract.md#L44-L56), including timing, fee and removal. The arithmetic result alone does not establish authorization or protection against front-running.

See the [integration requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) for the entry.

<details>
<summary>Compiler assumptions</summary>

No compiler-generated axiom occurs in the checked declarations. [`withdrawIdeal_refuted`](../property_4/theorem_4.lean#L12) concerns the [patched build](../../specification/SPECIFICATION.md#compatibility-patches). Transferring its result to the original source or a deployment requires the [correspondence checks](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary).

- [`A-BYTES` and `A-ENCODING`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L81-L82) · [unresolved]

  The [relation](../../transpile_acir_lean/ABI.lean#L31-L32) uses the [certified program](../../transpile_acir_lean/Cert.lean#L362). Its checked encoding must be the one extracted and interpreted by the consumer.
- [`A-ABI`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L85) · [unresolved]

  The compiler and verifier must agree with the [input readers and public order](../../transpile_acir_lean/ABI.lean#L15-L29) for [the entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8).
- [`A-BACKEND`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L83-L89) · [unresolved]

  The argument uses a lower counterexample and its lift to upper acceptance as well as a characterization of both sides. To apply the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L19-L31) to Barretenberg 6.0.0, backend acceptance must imply upper acceptance, and lower acceptance must suffice for backend acceptance. No deployed verifier was checked.

</details>

<details>
<summary>Lean standard assumptions</summary>

This agent review accepts the standard axioms below and assumes [kernel correctness](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L80). The [replay check](../../../../shared_proof_support/helper/global/replay.py#L201-L222) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). The negation uses no choice. Each line of the table groups declarations with identical dependencies. The paths below show how each standard axiom enters the principal results.

| Exact transitive axioms | Checked declarations |
| --- | --- |
| `propext`, `Quot.sound` | [`RLN.Withdraw.withdrawIdeal_refuted`](theorem_4.lean#L12)<br>[`RLN.Withdraw.LargeAddress.lower`](../property_1/Counterexample.lean#L21)<br>[`RLN.Withdraw.LargeAddress.upper`](../property_1/Counterexample.lean#L24)<br>[`RLN.Withdraw.LargeAddress.facts`](../property_1/Counterexample.lean#L27)<br>[`RLN.Withdraw.honest`](Honest.lean#L11)<br>[`crates.withdraw.proofs.property_1.Witness.accepted`](../property_1/Witness.lean#L131)<br>[`crates.withdraw.proofs.property_1.Witness.acceptsPublic`](../property_1/Witness.lean#L143) |
| `propext` | [`crates.withdraw.proofs.property_1.Witness.publicInputs_eq`](../property_1/Witness.lean#L139) |
| `propext`, `Classical.choice`, `Quot.sound` | [`RLN.Withdraw.withdrawal_sound`](theorem_4.lean#L19)<br>[`RLN.Withdraw.withdrawal_exact`](theorem_4.lean#L28) |

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1608-L1615) · [resolved]

  Propositional extensionality lets the proof rewrite equivalent propositions.

  [`withdrawIdeal_refuted`](theorem_4.lean#L12) → [`upper`](../property_1/Counterexample.lean#L24) → [`accepted`](../property_1/Witness.lean#L131) → [`AcirLib.accepts_of_checkMain`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Opcode.lean#L91-L100) → [`AcirLib.accepts_of_checkMain._simp_1_2`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Opcode.lean#L91-L100) → `propext`

  [`withdrawal_sound`](theorem_4.lean#L19) → [`commitment`](../property_2/theorem_2.lean#L12) → [`accepted_iff`](../property_2/Block.lean#L44) → `propext`

  [`withdrawal_exact`](theorem_4.lean#L28) → [`commitment`](../property_2/theorem_2.lean#L12) → [`accepted_iff`](../property_2/Block.lean#L44) → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  Quotient soundness underlies function extensionality.

  [`withdrawIdeal_refuted`](theorem_4.lean#L12) → [`upper`](../property_1/Counterexample.lean#L24) → [`accepted`](../property_1/Witness.lean#L131) → [`AcirLib.accepts_of_checkMain`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Opcode.lean#L91-L100) → `forall_congr` → [`funext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L578-L592) → `Quot.sound`

  [`withdrawal_sound`](theorem_4.lean#L19) → [`commitment`](../property_2/theorem_2.lean#L12) → [`accepted_iff`](../property_2/Block.lean#L44) → `RLN.Call.run` → `forall_congr` → [`funext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L578-L592) → `Quot.sound`

  [`withdrawal_exact`](theorem_4.lean#L28) → [`commitment`](../property_2/theorem_2.lean#L12) → [`accepted_iff`](../property_2/Block.lean#L44) → `RLN.Call.run` → `forall_congr` → [`funext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L578-L592) → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L844-L865) · [resolved]

  Classical decidability uses choice, including in generated arithmetic and logical proof terms.

  [`withdrawal_sound`](theorem_4.lean#L19) → [`commitment`](../property_2/theorem_2.lean#L12) → `commit` → `RLN.Poseidon.commitHash` → `RLN.Poseidon.commitHash._proof_6` → `RLN.Poseidon.add_zero_field` → `RLN.Poseidon.add_zero_field._proof_1_1` → [`Classical.byContradiction`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L137-L139) → [`Classical.propDecidable`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L81-L88) → `Classical.choice`

  [`withdrawal_exact`](theorem_4.lean#L28) → [`commitment`](../property_2/theorem_2.lean#L12) → `commit` → `RLN.Poseidon.commitHash` → `RLN.Poseidon.commitHash._proof_6` → `RLN.Poseidon.add_zero_field` → `RLN.Poseidon.add_zero_field._proof_1_1` → [`Classical.byContradiction`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L137-L139) → [`Classical.propDecidable`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Classical.lean#L81-L88) → `Classical.choice`

</details>
