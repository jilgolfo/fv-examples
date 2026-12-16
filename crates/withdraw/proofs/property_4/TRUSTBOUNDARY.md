# Trust boundary for withdraw P-shared.2 · Full soundness

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#combined)

## Claim

Every upper-accepted pair meets the entire ideal relation on the same public and private values.

$`R^{\mathrm{upper}}(x,w)\Rightarrow S(x,w)`$

## Checked declaration

**Disproven.** [`RLN.Withdraw.withdrawIdeal_refuted`](../property_4/theorem_4.lean#L12) proves the negation with no hypotheses. The [lower execution](../property_1/Counterexample.lean#L21) fixes the complete original ABI pair. [Lower implies upper](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/tool/Acir/Proofs/SemRun.lean#L108-L116) supplies the same accepted pair for soundness. This is an assignment-level result for the certified patched build.

## Case analysis

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| [P1](../../specification/SPECIFICATION.md#p-1) · The original public recipient is a canonical 160-bit address under decision D2. | not in the circuit | [refutation](../property_1/theorem_1.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) | none found |
| [P2](../../specification/SPECIFICATION.md#p-2) · The identity commitment is the unary hash of the supplied secret for every public recipient. | proved | [proof](../property_2/theorem_2.lean#L12) | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) · [Poseidon](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L40) | not needed |

**The strict ideal fails on the recipient bound.** The commitment equation holds for the example but the recipient exceeds 160 bits. The conjunction therefore fails.

The [withdrawal entry](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) takes a public field and hashes only the secret. No range test enforces [D2](../../specification/SPEC_DECISIONS.md#2-gap-decisions). The [protocol text](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L99-L110) describes a field denoting an ETH recipient without a bit rule. The [patch](../../patches/src/main_patch.nr#L4-L13) changes the hash import, leaving the operand and recipient untouched. The [certificate](../../transpile_acir_lean/Cert.lean#L349-L354) and [ABI](../../transpile_acir_lean/ABI.lean#L24-L29) retain the address as a public slot. Two assignments with different public values do not demonstrate changing the recipient of an existing proof or transaction.

The [input](../property_1/helper/global/Prover.toml) changes one supplied coordinate from the [honest case](../satisfiability/helper/global/Prover.toml). Nargo produced the [witness](../property_1/Witness.lean#L131). Both executable checks passed. Lean checked [acceptance and the relevant predicates](../property_1/Counterexample.lean#L21-L30) on that same assignment. This refutes the original claim. The width violation is visible in the public field itself. There is no claim about how a deployed application would handle it.

**What follows from acceptance.** [`withdrawal_sound`](../property_4/theorem_4.lean#L19) combines public placement, the commitment and a fresh extension for any field recipient. [`withdrawal_exact`](../property_4/theorem_4.lean#L28) proves that acceptance on either side is equivalent to the [commitment equation](../property_4/Statement.lean) alone. There is no address premise. The [decision log](../../specification/SPEC_DECISIONS.md#3-left-out-of-the-ideal-specification) keeps the original condition and the proved guarantee side by side.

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

  [`withdrawIdeal_refuted`](../property_4/theorem_4.lean#L12) → `LargeAddress.upper` → `crates.withdraw.proofs.property_1.Witness.accepted` → `AcirLib.accepts_of_checkMain` → `AcirLib.accepts_of_checkMain._simp_1_2` → `propext`

  [`withdrawal_sound`](../property_4/theorem_4.lean#L19) → `commitment` → `accepted_iff` → `propext`

- [`Quot.sound`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L543-L592) · [resolved]

  [`withdrawIdeal_refuted`](../property_4/theorem_4.lean#L12) → `LargeAddress.upper` → `crates.withdraw.proofs.property_1.Witness.accepted` → `AcirLib.accepts_of_checkMain` → `forall_congr` → `funext` → `Quot.sound`

  [`withdrawal_sound`](../property_4/theorem_4.lean#L19) → `commitment` → `accepted_iff` → `RLN.Call.run` → `forall_congr` → `funext` → `Quot.sound`

- [`Classical.choice`](https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/src/Init/Prelude.lean#L865) · [resolved]

  [`withdrawal_sound`](../property_4/theorem_4.lean#L19) → `commitment` → `commit` → … → `RLN.Poseidon.add_zero_field._proof_1_1` → `Classical.byContradiction` → `Classical.propDecidable` → `Classical.choice`

</details>
