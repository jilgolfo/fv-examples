# Oxide refund circuits

## Oxide

## Table of Contents

- [Overview](#overview)
  - [Background](#background)
- [Coverage](#coverage)
  - [Target Code and Revision](#target-code-and-revision)
  - [Supporting Documentation](#supporting-documentation)
  - [Circuit List](#circuit-list)
  - [Status](#status)
  - [Dependencies](#dependencies)
- [Formal Verification](#formal-verification)
  - [Regeneration](#regeneration)
  - [Circuits](#circuits)
    - [unprocessed_deposit_refund](#unprocessed_deposit_refund)
    - [frozen_deposits_refund](#frozen_deposits_refund)
    - [frozen_notes_refund](#frozen_notes_refund)
- [Our Methodology](#our-methodology)

# Overview

## Background

Oxide escrows assets on L1 and represents them on Aztec L2. If a portal freezes, the refund flow lets an authorized owner recover unprocessed deposits, processed but unspent deposits, or unspent private notes against the frozen state.

This OpenAI Codex agent review imported the exact shipped ACIR bytes into Lean with acir-lean, certified their wire encodings and ABI layouts, checked one accepting assignment per entry and proved or partially proved the specification properties listed below. The separate [direct-verifier review](DIRECT_VERIFIER_INTEGRATION_REVIEW.md) traces the checked sparse-batch counterexamples into the portal and TEE integrations.

In this branch of Oxide, we aim to prove soundness and completeness for the circuits in scope. The owner supplied a [source-and-gap guide recorded by hash](build-parameters.json), and the agent review automatically generated the three circuit specifications from that guide, the pinned design sources and the shipped programs. Soundness and completeness are defined relative to those generated specifications.

# Coverage

## Target Code and Revision

The verification covers the three refund programs shipped in Oxide's pinned Noir artifact archive. The Lean certificates bind each imported program to every byte of its extracted ACIR and bind its public, private and return ABI coordinates.

The following components were in scope.

- [Oxide refund circuit artifacts](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/pinned-noir-artifacts.tar.gz)
- [Unprocessed deposit refund source](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/unprocessed_deposit_refund/src/main.nr)
- [Frozen deposits refund source](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/frozen_deposits_refund/src/main.nr)
- [Frozen notes refund source](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/frozen_notes_refund/src/main.nr)

The following components were outside the formal verification scope.

- [OxidePortal deployment, state transitions and payments](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/l1-contracts/src/core/OxidePortal.sol)
- [TEE implementation and admission](https://github.com/aztec-labs-eng/oxide/tree/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/yarn-project/tee-enclave)
- The prover backend, deployed verification keys and off-repository consumers of the generated verifier contracts

The initial review used the following source revisions.

- Oxide — [`71a9b78c6e3f76a0cf3033ea104d07c59abf01bc`](https://github.com/aztec-labs-eng/oxide/tree/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc)

The verification used the following revisions.

- Circuit formalization — `48eb25f0c241e5ad2cd38a4c5f46bc0bd6ae636d` ([verification record](build-parameters.json))
- acir-lean — [`7c69f219ae69c395865fd2a0ed731f877591306f`](https://github.com/jilgolfo/acir-lean/tree/7c69f219ae69c395865fd2a0ed731f877591306f)

The review used the local `circuit_formalization_acir` repository clone.

All file references in this document use Unix-style paths relative to the project's root directory. Third-party code and dependencies are outside the review scope except where explicitly included.

## Supporting Documentation

The following project documentation was available to the review team.

- [Oxide engineering design](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md)
- [Refund SDK documentation](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/docs/sdk/refunds.md)
- [Portal freeze documentation](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/docs/portal/freeze.md)

This repository also references the following sources.

- [Build and compatibility record](build-parameters.json)
- [Direct verifier integration review](DIRECT_VERIFIER_INTEGRATION_REVIEW.md)
- [Reproduction instructions](AGENTS.md)

## Circuit List

| Circuit | Pinned source entry |
| --- | --- |
| [unprocessed_deposit_refund (`main`)](#circuit-unprocessed-deposit-refund) | [`noir-projects/unprocessed_deposit_refund/src/main.nr`](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/unprocessed_deposit_refund/src/main.nr#L17) |
| [frozen_deposits_refund (`main`)](#circuit-frozen-deposits-refund) | [`noir-projects/frozen_deposits_refund/src/main.nr`](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/frozen_deposits_refund/src/main.nr#L30) |
| [frozen_notes_refund (`main`)](#circuit-frozen-notes-refund) | [`noir-projects/frozen_notes_refund/src/main.nr`](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/frozen_notes_refund/src/main.nr#L28) |

## Status

`frozen_deposits_refund` and `frozen_notes_refund` independently treat every nonzero-amount slot as active but do not require active slots to form the promised nonempty prefix. The required prefix and canonical padding are [P5.1](noir-projects/frozen_deposits_refund/specification/SPECIFICATION.md#p-5). The source guards each slot only by its own amount in [frozen deposits](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/frozen_deposits_refund/src/main.nr#L82-L118) and [frozen notes](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/noir-projects/frozen_notes_refund/src/main.nr#L79-L110). Lean checked accepted assignments with slot 0 empty and slot 1 active, formally refuting both whole P5.1 claims. A raw verifier consumer can accept those sparse proofs. The pinned portal blocks the construction by independently requiring and constructing a compact nonzero returned-nullifier prefix before proof verification. [Exploitability review](DIRECT_VERIFIER_INTEGRATION_REVIEW.md)

The owner supplied a source-and-gap locator rather than a complete formal specification. The agent review derived the specifications from it and from the pinned design, source, ABI and test evidence. Owner review remains pending for all gap decisions: 8 for unprocessed deposits, 12 for frozen deposits and 13 for frozen notes.

The clauses not established in full, and the freedom each leaves to a prover, are recorded below.

- **Unprocessed deposit.** [P2.1, P4.1, P5.1, P6.1 and P-shared.1](noir-projects/unprocessed_deposit_refund/specification/SPEC_DECISIONS.md#3-left-out-of-the-ideal-specification) leave parts of scalar and index canonicality, the complete account and credential transcript, deposit reconstruction, active-output nonzeroness and whole-circuit composition open. [Q2.1, Q3.1, Q4.1, Q5.1 and Q-shared.1](noir-projects/unprocessed_deposit_refund/specification/SPEC_DECISIONS.md#open-completeness-constructions) leave a prover without a checked common construction for every valid width witness, archive opening, credential branch, deposit comparison and full trace.
- **Frozen deposits.** [P2.1, P4.1, P5.1, P6.1, P7.1, P8.1, P9.1 and P-shared.1](noir-projects/frozen_deposits_refund/specification/SPEC_DECISIONS.md#3-left-out-of-the-ideal-specification) leave parts of canonical encoding, authorization, item and predecessor openings, active-item interpretation, distinct nonzero returns and whole-circuit composition open; P5.1 additionally permits sparse activity and is disproved. [Q2.1, Q3.1, Q4.1, Q5.1, Q6.1, Q7.1, Q9.1 and Q-shared.1](noir-projects/frozen_deposits_refund/specification/SPEC_DECISIONS.md#open-completeness-constructions) leave the corresponding common lower-side witness constructions open.
- **Frozen notes.** [P2.1, P4.1, P5.1, P6.1, P7.1, P8.1, P9.1 and P-shared.1](noir-projects/frozen_notes_refund/specification/SPEC_DECISIONS.md#3-left-out-of-the-ideal-specification) leave parts of canonical encoding, authorization, note and predecessor openings, active-item interpretation, distinct nonzero returns and whole-circuit composition open; P5.1 additionally permits sparse activity and is disproved. [Q2.1, Q3.1, Q4.1, Q5.1, Q6.1, Q7.1, Q9.1 and Q-shared.1](noir-projects/frozen_notes_refund/specification/SPEC_DECISIONS.md#open-completeness-constructions) leave the corresponding common lower-side witness constructions open.

The clean release replay passed at formalization revision `48eb25f0c241e5ad2cd38a4c5f46bc0bd6ae636d`. It regenerated and byte-compared all three translations, compiled 24 extraction and ABI declarations, 6 satisfiability and example-profile declarations, and 75 credited property declarations. Each entry has a kernel-checked accepting ten-unit assignment. Those examples establish satisfiability only and do not imply universal soundness or completeness.

| Proposition status | Soundness rows | Completeness rows |
| --- | ---: | ---: |
| Verified | 6 | 6 |
| Verified under logical assumptions | 0 | 0 |
| Partially verified | 19 | 21 |
| Pending without a checked result | 0 | 0 |
| Disproved in the current tables | 2 | 0 |
| **Total** | **27** | **27** |

The full soundness and completeness implications remain open for all three circuits. Partial rows credit only the checked subclaim and hypotheses in their trust reports. Some root-binding results explicitly assume the BN254 no-zero-divisors law. Production interpretation also retains the approved open correspondence assumption between the shipped Noir `1.0.0-rc.3` opcode and ABI behavior and the pinned acir-lean model. The sparse-batch refutations use accepted lower-side assignments and standard Lean axioms only. [Proposition indexes](noir-projects/frozen_deposits_refund/specification/PROPOSITIONS.md) · [Verification record](build-parameters.json)

## Dependencies

| Dependency | Pinned source |
| --- | --- |
| acir-lean | [`7c69f219ae69c395865fd2a0ed731f877591306f`](https://github.com/jilgolfo/acir-lean/tree/7c69f219ae69c395865fd2a0ed731f877591306f) |
| Lean | `4.35.0` ([finalization record](build-parameters.json)) |
| Aztec | [`d2e67c1d938f06a6476dd7d4bd01e73771923dd1`](https://github.com/aztecprotocol/aztec-packages/tree/d2e67c1d938f06a6476dd7d4bd01e73771923dd1) |
| noir-lang/sha256 | [`eab74fc10d7f049a50728e8e8f4db01280fcf922`](https://github.com/noir-lang/sha256/tree/eab74fc10d7f049a50728e8e8f4db01280fcf922) |
| noir-lang/noir_base64 | [`82737dc95c824fccc056c35e94c81d600f33ca1d`](https://github.com/noir-lang/noir_base64/tree/82737dc95c824fccc056c35e94c81d600f33ca1d) |
| noir-lang/keccak256 | [`f64ab3af714aa1a1e2699243037e0f11fe5bf706`](https://github.com/noir-lang/keccak256/tree/f64ab3af714aa1a1e2699243037e0f11fe5bf706) |
| noir-lang/schnorr | [`9995bcc45e24c9eaccabe3bcf59c36f9aedaa00c`](https://github.com/noir-lang/schnorr/tree/9995bcc45e24c9eaccabe3bcf59c36f9aedaa00c) |

# Formal Verification

## Regeneration

To rerun the build with an AI agent, open the checkout and ask the agent to follow the build instructions in [AGENTS.md](AGENTS.md).

To run the checks yourself, start at the root of a clean checkout of the revision of this agent review and check your tool versions and build parameters against the [prerequisites](AGENTS.md#prerequisites) and [build record](build-parameters.json).

To check a selected circuit proof, run

```sh
python3 noir-projects/shared_proof_support/properties/helper/global/replay.py frozen_deposits_refund \
  --acir-lean "$ACIR_LEAN_SOURCE"
```

To regenerate the translations and check all published Lean proofs for the release, run

```sh
python3 helper/global/replay_release.py \
  --oxide "$OXIDE_SOURCE" --acir-lean "$ACIR_LEAN_SOURCE" --rebuild
```

Success ends with `release replay passed: 105 credited declarations`. The count consists of 24 extraction and ABI declarations, 6 satisfiability and example-profile declarations and 75 credited property declarations. Match the property declarations and their kernel axioms to each entry's proposition list and trust-boundary index. The checked command, toolchain, dispositions and initial interrupted-query correction are in the [build record](build-parameters.json). See the [checkout replay instructions](AGENTS.md#replay).

## Circuits

<a name="circuit-unprocessed-deposit-refund"></a>

### unprocessed_deposit_refund

<a name="circuit-unprocessed-deposit-refund-main"></a>

#### main

- [Specification](noir-projects/unprocessed_deposit_refund/specification/SPECIFICATION.md)
- [Specification Decisions](noir-projects/unprocessed_deposit_refund/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition List](noir-projects/unprocessed_deposit_refund/specification/PROPOSITIONS.md)
- [Trust Boundary](noir-projects/unprocessed_deposit_refund/TRUSTBOUNDARY_INDEX.md)

<a name="circuit-frozen-deposits-refund"></a>

### frozen_deposits_refund

<a name="circuit-frozen-deposits-refund-main"></a>

#### main

- [Specification](noir-projects/frozen_deposits_refund/specification/SPECIFICATION.md)
- [Specification Decisions](noir-projects/frozen_deposits_refund/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition List](noir-projects/frozen_deposits_refund/specification/PROPOSITIONS.md)
- [Trust Boundary](noir-projects/frozen_deposits_refund/TRUSTBOUNDARY_INDEX.md)

<a name="circuit-frozen-notes-refund"></a>

### frozen_notes_refund

<a name="circuit-frozen-notes-refund-main"></a>

#### main

- [Specification](noir-projects/frozen_notes_refund/specification/SPECIFICATION.md)
- [Specification Decisions](noir-projects/frozen_notes_refund/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition List](noir-projects/frozen_notes_refund/specification/PROPOSITIONS.md)
- [Trust Boundary](noir-projects/frozen_notes_refund/TRUSTBOUNDARY_INDEX.md)

# Our Methodology

We document each formalization step, from the circuit specification to the theorem checked in Lean. This gives the project team and human reviewers a clear view of the trust boundary. They can see what the proof establishes, which assumptions it uses, and which checks the surrounding system must enforce.
