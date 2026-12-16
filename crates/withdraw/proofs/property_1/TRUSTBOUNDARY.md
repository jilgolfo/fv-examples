# Trust boundary for withdraw P1.1 · Recipient encoding

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#p-1)

## Claim

The soundness claim for `withdraw::main` uses the [`v001` translation](../../transpile_acir_lean/TRUSTBOUNDARY.md#case-analysis).

For every upper-accepted ABI pair, the original public recipient is a canonical 160-bit address under decision D2.

$`R^{\mathrm{upper}}(x,w)\Rightarrow [a]\lt 2^{160}`$

## Case analysis

**WDR-01 · The public field can exceed the strict recipient bound.** The [withdrawal entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) preserves the complete recipient. It does not impose [D2](../../specification/SPEC_DECISIONS.md#2-final-interpretations). The [checked assignment](../property_1/Counterexample.lean#L13-L30) accepts 2¹⁶⁰ + 1234 with the same secret and commitment as the sample at 1234. This disproves the canonical encoding requirement and the strict conjunction. The [reference field equation](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L103-L110) holds for every accepted pair.

**Consequence.** A downstream conversion that silently drops high bits could treat distinct public fields as one address. Check the exact recipient before payout and enforce the agreed encoding before conversion. These results concern distinct public instances. They do not establish that an existing proof can be redirected.

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| [P1](../../specification/SPECIFICATION.md#p-1) · The original public recipient is a canonical 160-bit address under decision D2. | not in the circuit | [refutation](../property_1/theorem_1.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) | none found |

The [withdrawal entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) takes a public field and hashes only the secret. No range test enforces [D2](../../specification/SPEC_DECISIONS.md#2-final-interpretations). The [protocol text](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L99-L110) describes a field denoting an ETH recipient without a bit rule. The [patch](../../patches/src/main_patch.nr#L4-L13) changes the hash import, leaving the operand and recipient untouched. The [certificate](../../transpile_acir_lean/Cert.lean#L349-L354) and [ABI](../../transpile_acir_lean/ABI.lean#L24-L29) retain the address as a public slot. [All 330 constraints](../property_2/Block.lean#L42-L52) form the unary hash. [Arbitrary replacement](../property_3/theorem_3.lean#L13) gives an extension for any recipient. Two assignments with different public values do not demonstrate changing the recipient of an existing proof or transaction.

### Checked evidence

[`RLN.Withdraw.addressBound_refuted`](../property_1/theorem_1.lean#L12) proves the negation with no hypotheses. The [lower execution](../property_1/Counterexample.lean#L21) fixes the complete original ABI pair. [Lower implies upper](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Proofs/SemRun.lean#L108-L116) supplies the same accepted pair for soundness. This is an assignment-level result for the certified patched build.

The [input](../property_1/helper/global/Prover.toml) changes one supplied coordinate from the [honest case](../satisfiability/helper/global/Prover.toml). Nargo produced the [witness](../property_1/Witness.lean#L131). The [executor replay](../../../../shared_proof_support/helper/global/replay.py#L153-L184) reported both sides accepted. Lean checked [acceptance and the relevant predicates](../property_1/Counterexample.lean#L21-L30) on that same assignment. This refutes the original claim. The width violation is visible in the public field itself. There is no claim about how a deployed application would handle it.

**What follows from acceptance.** [`recipient_public`](../property_1/theorem_1.lean#L19) proves that the complete field occupies the first public slot, with the commitment in the second. Its only premise is acceptance on the upper side. The [results table](../../specification/SPEC_DECISIONS.md#3-results-and-limits) keeps the original condition and the proved guarantee side by side.

## Circuit trust boundary

No additional mathematical premise enters the checked negation or the upper-side implication for the weaker statement. The following checks apply to protocol use. No implementation of the external components is in the selected tree.

- **Recipient and commitment** · [unresolved]

  The verifier must check the [public pair](../../specification/SPECIFICATION.md#6-public-inputs) in order, compare the commitment to a live registration and bind the actual payout to that [recipient](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L99-L110). If [D2](../../specification/SPEC_DECISIONS.md#2-final-interpretations) applies, reject representatives outside the 160-bit interval before conversion.

- **Registry policy** · [unresolved]

  The contract must enforce the applicable [withdrawal or slashing rules](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/smart_contract.md#L44-L56), including timing, fee and removal. The arithmetic result alone does not establish authorization or protection against front-running.

See the [integration requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) for the entry.

<details>
<summary>Compiler assumptions</summary>

No compiler-generated axiom occurs in the checked declarations. [`addressBound_refuted`](../property_1/theorem_1.lean#L12) concerns the [patched build](../../specification/SPECIFICATION.md#compatibility-patches). Transferring its result to the original source or a deployment requires the [correspondence checks](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary).

- [`A-BYTES` and `A-ENCODING`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L81-L82) · [unresolved]

  The [relation](../../transpile_acir_lean/ABI.lean#L31-L32) uses the [certified program](../../transpile_acir_lean/Cert.lean#L362). Its checked encoding must be the one extracted and interpreted by the consumer.
- [`A-ABI`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L85) · [unresolved]

  The compiler and verifier must agree with the [input readers and public order](../../transpile_acir_lean/ABI.lean#L15-L29) for [the entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8).
- [`A-BACKEND`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L83-L89) · [unresolved]

  The argument uses a lower counterexample and its lift to upper acceptance. To apply the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L19-L31) to Barretenberg 6.0.0, backend acceptance must imply upper acceptance, and lower acceptance must suffice for backend acceptance. No deployed verifier was checked.

</details>

<details>
<summary>Lean standard assumptions</summary>

This agent review accepts the standard axioms below and assumes [kernel correctness](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#L80). The [replay check](../../../../shared_proof_support/helper/global/replay.py#L201-L222) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). The negation uses no choice. Each line of the table groups declarations with identical dependencies. The paths below show how each standard axiom enters the principal results.

| Exact transitive axioms | Checked declarations |
| --- | --- |
| `propext`, `Quot.sound` | [`RLN.Withdraw.addressBound_refuted`](theorem_1.lean#L12)<br>[`RLN.Withdraw.LargeAddress.lower`](Counterexample.lean#L21)<br>[`RLN.Withdraw.LargeAddress.upper`](Counterexample.lean#L24)<br>[`RLN.Withdraw.LargeAddress.facts`](Counterexample.lean#L27)<br>[`RLN.Withdraw.honest`](../property_4/Honest.lean#L11)<br>[`crates.withdraw.proofs.property_1.Witness.accepted`](Witness.lean#L131)<br>[`crates.withdraw.proofs.property_1.Witness.acceptsPublic`](Witness.lean#L143) |
| `propext` | [`crates.withdraw.proofs.property_1.Witness.publicInputs_eq`](Witness.lean#L139)<br>[`RLN.Withdraw.recipient_public`](theorem_1.lean#L19) |

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1608-L1615) · [resolved]

  Propositional extensionality lets the proof rewrite equivalent propositions.

  [`addressBound_refuted`](theorem_1.lean#L12) → [`upper`](Counterexample.lean#L24) → [`accepted`](Witness.lean#L131) → [`AcirLib.accepts_of_checkMain`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Opcode.lean#L91-L100) → [`AcirLib.accepts_of_checkMain._simp_1_2`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Opcode.lean#L91-L100) → `propext`

  [`recipient_public`](theorem_1.lean#L19) → `Acir.Program.accepts` → `List.instGetElem?NatLtLength` → `List.get!Internal` → `List.get!Internal._f` → … → `Nat.bitwise_rec_lemma` → `Nat.div_lt_self` → `eq_false` → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  Quotient soundness underlies function extensionality.

  [`addressBound_refuted`](theorem_1.lean#L12) → [`upper`](Counterexample.lean#L24) → [`accepted`](Witness.lean#L131) → [`AcirLib.accepts_of_checkMain`](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/AcirLib/Opcode.lean#L91-L100) → `forall_congr` → [`funext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L578-L592) → `Quot.sound`

</details>
