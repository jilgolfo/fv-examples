# Rate-Limiting Nullifier circuits

## rln.nr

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
    - [signal](#signal)
    - [withdraw](#withdraw)
- [Our Methodology](#our-methodology)

# Overview

## Background

Rate-Limiting Nullifier (RLN) lets members of a group send messages without revealing which member sent them. A per-member allowance limits messages in each time period. A public value called a nullifier helps the application recognize reuse of a message number.

This agent review used acir-lean to import the two compiled circuits into Lean. It checked which public and private inputs can satisfy each program, which outputs they determine and whether every permitted input and output combination has an execution.

In this branch of rln.nr, we aim to prove soundness and completeness for the circuits in scope. The user selected the [RLN documentation](https://rate-limiting-nullifier.github.io/rln-docs/rln.html). We automatically generated the two Noir specifications from its [formal requirements](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L25-L110) and the pinned interfaces. Soundness asks whether every accepted assignment satisfies its specification. Completeness asks whether every specified public and private pair extends to an accepted assignment.

# Coverage

## Target Code and Revision

The review covers `signal::main`, its [Merkle and comparison helpers](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L24), `withdraw::main` and the hash calculations they use. Noir 1.0.0 could not resolve the original Poseidon import and requires 32-bit array indices. Both staged packages use the pinned fixed-arity Poseidon library. The signal helper also widens the two Boolean array indices to `u32`. The proofs cover the resulting local ACIR. Transferring them to the original source or a deployment requires separate evidence of equivalence.

The following components were in scope.

- [Noir workspace, both binaries and their local helpers](https://github.com/jilgolfo/rln.nr-jilgolfo/tree/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates)

The following components were outside the formal verification scope.

- [Application and verifier logic](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/what_is_rln.md#L32-L45)
- [Registry, withdrawal and slashing transactions](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/smart_contract.md#L44-L56)

The initial review used the following source revisions.

- rln.nr on `main` — [`f48fc4455a643ec4772fa8e41ae99582e41110cb`](https://github.com/jilgolfo/rln.nr-jilgolfo/tree/f48fc4455a643ec4772fa8e41ae99582e41110cb)

The verification used the following revisions.

- v001 ACIR translations and Lean proofs — `b610bf85fb084d77aacfd365564a8488a29daaea` ([verification record](build-parameters.json))

The review used the following repository clone.

- [jilgolfo/rln.nr-jilgolfo at the selected revision](https://github.com/jilgolfo/rln.nr-jilgolfo/tree/f48fc4455a643ec4772fa8e41ae99582e41110cb)

All file references in this document use Unix-style paths relative to the project’s root directory. Third-party code and dependencies are outside the review scope except where explicitly included.

## Supporting Documentation

The following project documentation was available to the review team.

- [rln.nr project description](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/README.md#L9-L13)

This repository also references the following sources.

- [RLN formal specification for the Circom circuits](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L25-L110)
- [Registration, rate commitments and epochs](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln_in_details.md#L51-L76)
- [ACIR semantics and backend assumptions](https://github.com/jilgolfo/acir-lean/blob/9d9d4c69bcb58d050d2348526a6c6f3774320397/TRUST.md#assumptions)

## Circuit List

| Circuit | Pinned source entry |
| --- | --- |
| [signal (main)](#circuit-signal-main) | [`crates/signal/src/main.nr`](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) |
| [withdraw (main)](#circuit-withdraw-main) | [`crates/withdraw/src/main.nr`](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) |

## Status

**`signal` accepts a message ID greater than the user limit.** The [RLN range check](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L41-L57) requires the original ID to fit the chosen width and be strictly below the limit. [`less_than`](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L19-L24) compares only the low 32 bits of `message_id` and `user_message_limit`. The [caller](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L24-L39) hashes the full ID. At limit 4, ID 4,294,967,299 passes as 3. Compared with ID 3, the [checked assignment](crates/signal/proofs/property_3/Counterexample.lean#L20-L46) keeps the same secret, Merkle path, root, message coordinate and external nullifier while producing a different share and internal nullifier.

Lean [refutes full signal soundness](crates/signal/proofs/property_8/TRUSTBOUNDARY.md#case-analysis) for the supplied public and private values. For every such pair, both ACIR semantics accept exactly when the two low 32-bit values are in strict order and all three output equations hold. This theorem assumes no input bounds. On accepted pairs, [the ideal holds exactly when](crates/signal/proofs/property_8/theorem_8.lean#L38-L44) all directions are bits and both full counters fit. The finding establishes an extra nullifier for the checked example. Its effect on any particular service depends on that service’s verification rules.

The user supplied the [RLN documentation](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/rln.md#L7). The agent mapped its [parameterized Circom requirements](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L41-L110) to the Noir interfaces, including depth 16 and width 32. The agent also modeled a canonical 160-bit withdrawal address. The [withdrawal description](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md#L99-L110) explicitly gives a field element and leaves its encoding open.

All four [signal decisions](crates/signal/specification/SPEC_DECISIONS.md#2-gap-decisions) and all three [withdraw decisions](crates/withdraw/specification/SPEC_DECISIONS.md#2-gap-decisions) have human review pending. These are the unmet requirements and their consequences.

- [Signal W1](crates/signal/specification/SPEC_DECISIONS.md#3-left-out-of-the-ideal-specification) allows a [direction of 2](crates/signal/proofs/property_1/TRUSTBOUNDARY.md#case-analysis) in place of zero with every public field unchanged.
- [Signal W2](crates/signal/specification/SPEC_DECISIONS.md#3-left-out-of-the-ideal-specification) allows an [ID above 32 bits](crates/signal/proofs/property_3/TRUSTBOUNDARY.md#case-analysis) at the same leaf and root.
- [Signal W3](crates/signal/specification/SPEC_DECISIONS.md#3-left-out-of-the-ideal-specification) allows a [limit of 2³² + 4](crates/signal/proofs/property_4/TRUSTBOUNDARY.md#case-analysis) with ID 3, changing the root in this example.
- [Signal W4](crates/signal/specification/SPEC_DECISIONS.md#3-left-out-of-the-ideal-specification) allows the [full ID to exceed the limit](crates/signal/proofs/property_5/TRUSTBOUNDARY.md#case-analysis) in the same assignment as W2.
- [Signal W-all](crates/signal/specification/SPEC_DECISIONS.md#3-left-out-of-the-ideal-specification) allows these deviations from the [combined requirement](crates/signal/proofs/property_8/TRUSTBOUNDARY.md#case-analysis) even though every root, share and internal nullifier follows the specified equations.
- [Withdraw W1](crates/withdraw/specification/SPEC_DECISIONS.md#3-left-out-of-the-ideal-specification) allows [recipient 2¹⁶⁰ + 1234](crates/withdraw/proofs/property_1/TRUSTBOUNDARY.md#case-analysis) with the same secret and commitment as 1234.
- [Withdraw W-all](crates/withdraw/specification/SPEC_DECISIONS.md#3-left-out-of-the-ideal-specification) allows [any public recipient field](crates/withdraw/proofs/property_4/TRUSTBOUNDARY.md#case-analysis) with the correct unary commitment, refuting the combined claim under the added encoding requirement.

The clean replay passed. Separate satisfiability proofs exhibit one lower execution each for [signal](crates/signal/proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis) and [withdraw](crates/withdraw/proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis) with freely chosen inputs. Both original strict soundness implications are disproven. Lean proved completeness for [signal](crates/signal/proofs/property_16/TRUSTBOUNDARY.md#case-analysis) and [withdraw](crates/withdraw/proofs/property_7/TRUSTBOUNDARY.md#case-analysis) by constructing one joint execution per ideal pair. The totals include the combined claims and count overlapping refutations separately.

| Proposition status | Soundness rows | Completeness rows |
| --- | ---: | ---: |
| Verified | 5 | 11 |
| Verified under logical assumptions | 0 | 0 |
| Partially verified | 0 | 0 |
| Pending without a checked result | 0 | 0 |
| Disproved in the current tables | 7 | 0 |
| **Total** | **12** | **11** |

No extra logical hypotheses enter the verified rows. The [signal](crates/signal/specification/PROPOSITIONS.md) and [withdraw](crates/withdraw/specification/PROPOSITIONS.md) proofs use upper acceptance for soundness and the stated ideal for lower completeness. The withdrawal commitment equation is [necessary and sufficient](crates/withdraw/proofs/property_4/theorem_4.lean#L28) for both semantics with a field recipient. Choosing another recipient gives a new public statement. The construction does not show that an existing proof can redirect a payout. The [signal](crates/signal/transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary) and [withdraw](crates/withdraw/transpile_acir_lean/TRUSTBOUNDARY.md#circuit-trust-boundary) reports separate kernel and encoding assumptions from application checks on context, registration, proof binding and payout.

## Dependencies

| Dependency | Pinned source |
| --- | --- |
| Noir and Nargo 1.0.0 | [`275d3ab1a5c916c6ea73e8d6b943f685f574500c`](https://github.com/noir-lang/noir/tree/275d3ab1a5c916c6ea73e8d6b943f685f574500c) |
| acir-lean | [`9d9d4c69bcb58d050d2348526a6c6f3774320397`](https://github.com/jilgolfo/acir-lean/tree/9d9d4c69bcb58d050d2348526a6c6f3774320397) |
| Lean 4.35.0 and Lake | [`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`](https://github.com/leanprover/lean4/tree/eb6cafb7290e8bd5f2937522d8d804f58f02bafc) |
| Poseidon v0.4.0 | [`e105cdd5c79c222860d53c5dfdb8fa8012b291c0`](https://github.com/noir-lang/poseidon/tree/e105cdd5c79c222860d53c5dfdb8fa8012b291c0) |

# Formal Verification

## Regeneration

To rerun the build with an AI agent, open the checkout and ask the agent to follow the build instructions in [AGENTS.md](AGENTS.md).

To run the checks yourself, start at the root of a clean checkout of the revision of this agent review and check your tool versions and build parameters against the [prerequisites](AGENTS.md#prerequisites) and [build record](build-parameters.json).

Use Nargo 1.0.0, Lean 4.35.0 with Lake, Python 3.12, Git and GNU patch on a POSIX host. The helper fetches Poseidon. Access to the acir-lean repository may require authentication. To reproduce the tested setup with a supplied clean tool checkout, set `ACIR_LEAN` to its absolute path.

To check a selected circuit proof, run

```sh
python3 shared_proof_support/helper/global/replay.py --entry signal --target P3.1
```

To regenerate the translations and check all published Lean proofs for the release, run

```sh
python3 shared_proof_support/helper/global/replay.py --target all --clean
```

The selected check reports `PASS` for 37 declarations, including the refutation of signal P3.1. The clean command prints two `certificate ok` results and `PASS: 176 declarations checked, 98 modules built, 0 modules reused.` Each proposition row names its theorem and trust report. Match its declaration and kernel dependencies against `checked.json` and the entry and row ID in the [build record](build-parameters.json). For a disproven claim, success means Lean checked its negation. See the [checkout replay instructions](AGENTS.md#replay).

## Circuits

<a name="circuit-signal"></a>

### signal

<a name="circuit-signal-main"></a>

#### main

- [Specification](crates/signal/specification/SPECIFICATION.md)
- [Specification Decisions](crates/signal/specification/SPEC_DECISIONS.md)
- [Patches](crates/signal/patches/)
- [Proposition List](crates/signal/specification/PROPOSITIONS.md)
- [Trust Boundary](crates/signal/TRUSTBOUNDARY_INDEX.md)

<a name="circuit-withdraw"></a>

### withdraw

<a name="circuit-withdraw-main"></a>

#### main

- [Specification](crates/withdraw/specification/SPECIFICATION.md)
- [Specification Decisions](crates/withdraw/specification/SPEC_DECISIONS.md)
- [Patches](crates/withdraw/patches/)
- [Proposition List](crates/withdraw/specification/PROPOSITIONS.md)
- [Trust Boundary](crates/withdraw/TRUSTBOUNDARY_INDEX.md)

# Our Methodology

We document each formalization step, from the circuit specification to the theorem checked in Lean. This gives the project team and human reviewers a clear view of the trust boundary. They can see what the proof establishes, which assumptions it uses, and which checks the surrounding system must enforce.
