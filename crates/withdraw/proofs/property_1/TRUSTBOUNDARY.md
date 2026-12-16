# Trust boundary for withdraw P1.1 · Recipient encoding

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#p-1)

## Claim

For every upper-accepted ABI pair, the original public recipient is a canonical 160-bit address under decision D2.

$`R^{\mathrm{upper}}(x,w)\Rightarrow [a]\lt 2^{160}`$

## Checked declaration

**Disproven.** [`RLN.Withdraw.addressBound_refuted`](../property_1/theorem_1.lean#L12) proves the negation with no hypotheses. The [lower execution](../property_1/Counterexample.lean#L21) fixes the complete original ABI pair. [Lower implies upper](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Proofs/SemRun.lean#L108-L116) supplies the same accepted pair for soundness. This is an assignment-level result for the certified patched build.

## Case analysis

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| [P1](../../specification/SPECIFICATION.md#p-1) · The original public recipient is a canonical 160-bit address under decision D2. | not in the circuit | [refutation](../property_1/theorem_1.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) | none found |

**A public recipient above 160 bits passes.** The recipient 2¹⁶⁰ + 1234 gives the same secret and commitment as the honest instance with recipient 1234. Only the canonical encoding fails.

The [withdrawal entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) takes a public field and hashes only the secret. No range test enforces [D2](../../specification/SPEC_DECISIONS.md#2-gap-decisions). The [protocol text](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L99-L110) describes a field denoting an ETH recipient without a bit rule. The [patch](../../patches/src/main_patch.nr#L4-L13) changes the hash import, leaving the operand and recipient untouched. The [certificate](../../transpile_acir_lean/Cert.lean#L349-L354) and [ABI](../../transpile_acir_lean/ABI.lean#L24-L29) retain the address as a public slot. Two assignments with different public values do not demonstrate changing the recipient of an existing proof or transaction.

The [input](../property_1/helper/global/Prover.toml) changes one supplied coordinate from the [honest case](../satisfiability/helper/global/Prover.toml). Nargo produced the [witness](../property_1/Witness.lean#L131). Both executable checks passed. Lean checked [acceptance and the relevant predicates](../property_1/Counterexample.lean#L21-L30) on that same assignment. This refutes the original claim. The width violation is visible in the public field itself. There is no claim about how a deployed application would handle it.

**What follows from acceptance.** [`recipient_public`](../property_1/theorem_1.lean#L19) proves that the complete field occupies the first public slot, with the commitment in the second. Its only premise is acceptance on the upper side. The [decision log](../../specification/SPEC_DECISIONS.md#3-left-out-of-the-ideal-specification) keeps the original condition and the proved guarantee side by side.

## Circuit trust boundary

The Lean negation and the weaker implication need no external premise. The following checks concern protocol use.

- **Recipient handling** · [unresolved]

  The application must check the public recipient against the intended payout, including the canonical encoding if D2 applies. The selected source includes no payout contract. See the [integration conditions](../../specification/SPECIFICATION.md#12-external-verification-requirements).

<details>
<summary>Compiler assumptions</summary>

- `A-BYTES`, `A-ENCODING`, `A-ABI` and `A-BACKEND` · [unresolved]

  The [lower witness](../property_1/Counterexample.lean#L21) uses the [certified program](../../transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary) and the [formal sides](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Semantics.lean#L14-L33). Source equivalence, the compatibility changes and backend correspondence matter when transferring this result. The executor supplies data. No compiler-generated axioms were found.

</details>

<details>
<summary>Lean standard assumptions</summary>

[Replay](../../../../AGENTS.md#replay) compares `Lean.collectAxioms` with the [recorded inventory](../../../../build-parameters.json). This agent review accepts the standard axioms used by the negation and its supplement. The following dependency paths show one route per axiom for each. The negation uses no choice.

- [`propext`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Core.lean#L1612) · [resolved]

  [`addressBound_refuted`](../property_1/theorem_1.lean#L12) → `LargeAddress.upper` → `crates.withdraw.proofs.property_1.Witness.accepted` → `AcirLib.accepts_of_checkMain` → `AcirLib.accepts_of_checkMain._simp_1_2` → `propext`

  [`recipient_public`](../property_1/theorem_1.lean#L19) → `Acir.Program.accepts` → `List.instGetElem?NatLtLength` → … → `Nat.bitwise_rec_lemma` → `Nat.div_lt_self` → `eq_false` → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  [`addressBound_refuted`](../property_1/theorem_1.lean#L12) → `LargeAddress.upper` → `crates.withdraw.proofs.property_1.Witness.accepted` → `AcirLib.accepts_of_checkMain` → `forall_congr` → `funext` → `Quot.sound`

</details>
