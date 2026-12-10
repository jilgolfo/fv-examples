# Satisfiability of `unprocessed_deposit_refund`

## Claim

There is a public vector and a private ABI vector for which the shipped program accepts an internal assignment on the lower side. The public vector contains 10 field elements including all returned values. The theorem has no hypotheses or owner-fixed inputs. [Theorem](theorem.lean) · [Relation](Relation.lean)

## Checked declaration

`unprocessed_deposit_refund.proofs.satisfiability.satisfiable` uses `Witness.accepted`. Lean checked 65 groups of opcodes against the concrete assignment, including memory accesses and cryptographic operations. ABI projections provide the two quantified vectors. [Acceptance proof](Witness.lean#L1819) · [ABI](../../transpile_acir_lean/ABI.lean)

## Case analysis

This assignment represents one synthetic item of ten units. The signing test vector authorizes executor `0xe5ec` and payload hash `0x9a71` in fallback mode. The test account opens its own key commitments. The header, sibling paths and archive root were computed for this input. Oxide's pinned Noir runtime executed the shipped JSON and supplied 11,068 witness positions to the importer. The upstream runtime and input builder provide a candidate. Its acceptance follows from the kernel check. The existence theorem covers this assignment. Completeness for other refunds and soundness for arbitrary assignments remain separate obligations. [Project signature vector](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/refund_lib/src/migration_signature.nr#L102) · [Runtime call](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/yarn-project/refund-proof/src/index.ts) · [Build record](../../../../build-parameters.json)

The [kernel-checked example profile](Example.lean) checks the signing mode, executor, payload digest, ten-unit amount and nonzero public result on the accepted assignment. It checks the original public inbox position and private frozen cursor are both zero.

## Circuit trust boundary

The theorem uses the synthetic frozen root and account in the assignment. A real payout requires a portal that pins the relevant public inputs, checks the proof and enforces the applicable freeze, signature, nullifier and payout rules. These deployment checks are outside the theorem. [Portal](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/l1-contracts/src/core/OxidePortal.sol)

<details>
<summary>Compiler assumptions</summary>

Using the result for production requires the approved, open correspondence assumption between the shipped Noir release candidate and the pinned model. The same byte extraction, ABI interpretation and backend obligations as for the certificate apply. [Extraction trust boundary](../../transpile_acir_lean/TRUSTBOUNDARY.md)

</details>

<details>
<summary>Lean standard assumptions</summary>

The query on `unprocessed_deposit_refund.proofs.satisfiability.satisfiable` reports `propext` and `Quot.sound`. The query on `example_profile` reports the same two axioms. Both enter through the accepted witness and the checker equivalence used to combine the checked opcode groups. The final theorem also projects the ABI by reduction. The assignment and the theorem introduce no project axioms. [Checked witness](Witness.lean#L1819) · [Group checker](https://github.com/jilgolfo/acir-lean/blob/7c69f219ae69c395865fd2a0ed731f877591306f/AcirLib/Witness.lean#L222) · [Semantics equivalence](https://github.com/jilgolfo/acir-lean/blob/7c69f219ae69c395865fd2a0ed731f877591306f/Acir/Proofs/Semantics.lean#L78)

</details>
