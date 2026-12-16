# Settlement circuits

## Ledger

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
    - [order_total](#order_total)
    - [mid_price](#mid_price)
    - [payout_choice](#payout_choice)
    - [quota_slot](#quota_slot)
    - [pool_fee](#pool_fee)
    - [allow_list](#allow_list)
    - [note_pair](#note_pair)
    - [scale_factor](#scale_factor)
    - [secret_commitment](#secret_commitment)
- [Our Methodology](#our-methodology)

# Overview

## Background

The ledger checks orders, payouts, charges and supporting values before settlement.

This agent review checked the nine extracted Noir entries with Lean.

In this branch of Ledger, we aim to prove soundness and completeness for the circuits in scope. Both claims derive from the [owner specification](docs/specification.md), with the same public and private inputs in both directions.

# Coverage

## Target Code and Revision

The model covers assignment-level acceptance and public returns.

The following components were in scope.

- [All nine workspace members](Nargo.toml)

The following components were outside the formal verification scope.

- The verifier contract described in the [conventions](docs/specification.md#L3) and proof backend.

The initial review used the following source revisions.

- Ledger circuits — [`035ae05d04fcd0d5a04a8b6a37d9181d30465675`](Nargo.toml)

The verification used the following revisions.

- Clean replay — `7f619492334e6e34a252e8989d3be58bef5d6b4b` ([verification record](build-parameters.json))
- Final inputs after the Q2.1 header check — `da9aca0fb7a6257f90497740f3d2ef2c870f4b4c` ([guarded claim](crates/secret_commitment/proofs/property_5/TRUSTBOUNDARY.md#case-analysis))

The review used the following repository clone.

- [Local Ledger source snapshot](crates/)

All file references in this document use Unix-style paths relative to the project’s root directory. Third-party code and dependencies are outside the review scope except where explicitly included.

## Supporting Documentation

The following project documentation was available to the review team.

- [Ledger circuits specification](docs/specification.md)

This repository also references the following sources.

- [Lampe execution semantics](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Lampe/Lampe/Semantics.lean#L30)

## Circuit List

| Circuit | Pinned source entry |
| --- | --- |
| [order_total (main)](#circuit-order_total-main) | [`crates/order_total/src/main.nr`](crates/order_total/src/main.nr#L2) |
| [mid_price (main)](#circuit-mid_price-main) | [`crates/mid_price/src/main.nr`](crates/mid_price/src/main.nr#L2) |
| [payout_choice (main)](#circuit-payout_choice-main) | [`crates/payout_choice/src/main.nr`](crates/payout_choice/src/main.nr#L2) |
| [quota_slot (main)](#circuit-quota_slot-main) | [`crates/quota_slot/src/main.nr`](crates/quota_slot/src/main.nr#L2) |
| [pool_fee (main)](#circuit-pool_fee-main) | [`crates/pool_fee/src/main.nr`](crates/pool_fee/src/main.nr#L2) |
| [allow_list (main)](#circuit-allow_list-main) | [`crates/allow_list/src/main.nr`](crates/allow_list/src/main.nr#L2) |
| [note_pair (main)](#circuit-note_pair-main) | [`crates/note_pair/src/main.nr`](crates/note_pair/src/main.nr#L2) |
| [scale_factor (main)](#circuit-scale_factor-main) | [`crates/scale_factor/src/main.nr`](crates/scale_factor/src/main.nr#L2) |
| [secret_commitment (main)](#circuit-secret_commitment-main) | [`crates/secret_commitment/src/main.nr`](crates/secret_commitment/src/main.nr#L2) |

## Status

**[payout_choice](crates/payout_choice/src/main.nr#L2-L4) accepts a third payout.** The field selector lacks the [required bit check](docs/specification.md#L27-L33). With offers 5 and 9, selector 2 pays 13. [Lean proves](crates/payout_choice/proofs/property_4/TRUSTBOUNDARY.md#case-analysis) that the entry accepts this assignment and that no permitted selector explains the public payout. Distinct public offers and a valid public payout also reveal the selected branch.

- [quota_slot](crates/quota_slot/proofs/property_1/TRUSTBOUNDARY.md#case-analysis) accepts the limit itself. It [rejects zero](crates/quota_slot/proofs/property_2/TRUSTBOUNDARY.md#case-analysis) even with a positive limit.
- [scale_factor](crates/scale_factor/proofs/property_2/TRUSTBOUNDARY.md#case-analysis) can return zero. The square-plus-one formula alone cannot justify division.
- [mid_price](crates/mid_price/proofs/property_6/TRUSTBOUNDARY.md#case-analysis) rejects a valid midpoint when the sum exceeds u64. Two inputs of 2⁶³ suffice.
- [note_pair](crates/note_pair/proofs/property_6/TRUSTBOUNDARY.md#case-analysis) requires increasing order. Notes 5 and 3 cannot be merged in that order even though they are distinct and total 8.
- [allow_list](crates/allow_list/proofs/property_2/TRUSTBOUNDARY.md#case-analysis) admits all four indices. The unconstrained search skips index 3. Lean checks the discrepancy using a separate model of the loop. The compiled witness generator was not tested.
- [secret_commitment](crates/secret_commitment/proofs/property_3/TRUSTBOUNDARY.md#case-analysis) computes the specified digest in the model. The universal claim about distinct secrets remains open. Lean separated [two particular inputs](crates/secret_commitment/proofs/property_2/TRUSTBOUNDARY.md#case-analysis). No collision was established.

The owner supplied the requirements. Both pool fee decisions await human review. Each of the other eight entries has zero gap decisions. See the [decision record](crates/pool_fee/specification/SPEC_DECISIONS.md#2-gap-decisions).

The clean replay passed. All nine entries have a successful execution. Five entries meet full soundness and six meet full completeness. Three meet both in the translated relation — `order_total`, `pool_fee` and `allow_list`. Counts below include individual requirements and joint claims, so several rows can reflect one defect.

| Proposition status | Soundness rows | Completeness rows |
| --- | ---: | ---: |
| Verified | 16 | 18 |
| Verified under logical assumptions | 0 | 0 |
| Partially verified | 2 | 0 |
| Pending without a checked result | 0 | 0 |
| Disproved in the current tables | 5 | 5 |
| **Total** | **23** | **23** |

The [pool fee interpretation](crates/pool_fee/specification/SPEC_DECISIONS.md) assumes floor rounding and a unique Euclidean remainder. These are agent modeling decisions. The proofs use the unpatched Lampe semantics, [native certificate checks](crates/shared_proof_support/NATIVE.md) and a native digest comparison for one pair. Correct extraction, backend correspondence and verifier binding remain external. This agent review establishes no proof-system security or zero-knowledge guarantee. GitHub web rendering was not tested.

## Dependencies

| Dependency | Pinned source |
| --- | --- |
| Lampe and standard library | [`f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4`](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Cargo.toml) |
| Noir frontend | [`74d6be658e1ad252f87943292ba09bdd4da80bd4`](https://github.com/noir-lang/noir/tree/74d6be658e1ad252f87943292ba09bdd4da80bd4) |
| Lean and Lake | [4.29.1](lean-toolchain) |

# Formal Verification

## Regeneration

To rerun the build with an AI agent, open the checkout and ask the agent to follow the build instructions in [AGENTS.md](AGENTS.md).

To run the checks yourself, start at the root of a clean checkout of the revision of this agent review and check your tool versions and build parameters against the [prerequisites](AGENTS.md#prerequisites) and [build record](build-parameters.json).

To check a selected circuit proof, run

```sh
python3 helper/global/replay.py payout_choice
```

To regenerate the translations and check all published Lean proofs for the release, run

```sh
python3 helper/global/replay.py
```


The full command reports `Checked 111 modules` and `Matched 138 declarations`. The latter count includes 20 translated definitions or environments, nine satisfiability theorems, 46 row theorems and 63 supporting theorems. The scoped command checks 16 modules and matches 45 declarations. Follow each row's trust report to its checked declaration and compare the [kernel inventory](helper/global/kernel.json). A refutation or partial result keeps that status after replay. See the [checkout replay instructions](AGENTS.md#replay).

## Circuits

<a name="circuit-order_total"></a>

### order_total

<a name="circuit-order_total-main"></a>

#### main

- [Specification](crates/order_total/specification/SPECIFICATION.md)
- [Specification Decisions](crates/order_total/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition List](crates/order_total/specification/PROPOSITIONS.md)
- [Trust Boundary](crates/order_total/TRUSTBOUNDARY_INDEX.md)

<a name="circuit-mid_price"></a>

### mid_price

<a name="circuit-mid_price-main"></a>

#### main

- [Specification](crates/mid_price/specification/SPECIFICATION.md)
- [Specification Decisions](crates/mid_price/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition List](crates/mid_price/specification/PROPOSITIONS.md)
- [Trust Boundary](crates/mid_price/TRUSTBOUNDARY_INDEX.md)

<a name="circuit-payout_choice"></a>

### payout_choice

<a name="circuit-payout_choice-main"></a>

#### main

- [Specification](crates/payout_choice/specification/SPECIFICATION.md)
- [Specification Decisions](crates/payout_choice/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition List](crates/payout_choice/specification/PROPOSITIONS.md)
- [Trust Boundary](crates/payout_choice/TRUSTBOUNDARY_INDEX.md)

<a name="circuit-quota_slot"></a>

### quota_slot

<a name="circuit-quota_slot-main"></a>

#### main

- [Specification](crates/quota_slot/specification/SPECIFICATION.md)
- [Specification Decisions](crates/quota_slot/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition List](crates/quota_slot/specification/PROPOSITIONS.md)
- [Trust Boundary](crates/quota_slot/TRUSTBOUNDARY_INDEX.md)

<a name="circuit-pool_fee"></a>

### pool_fee

<a name="circuit-pool_fee-main"></a>

#### main

- [Specification](crates/pool_fee/specification/SPECIFICATION.md)
- [Specification Decisions](crates/pool_fee/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition List](crates/pool_fee/specification/PROPOSITIONS.md)
- [Trust Boundary](crates/pool_fee/TRUSTBOUNDARY_INDEX.md)

<a name="circuit-allow_list"></a>

### allow_list

<a name="circuit-allow_list-main"></a>

#### main

- [Specification](crates/allow_list/specification/SPECIFICATION.md)
- [Specification Decisions](crates/allow_list/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition List](crates/allow_list/specification/PROPOSITIONS.md)
- [Trust Boundary](crates/allow_list/TRUSTBOUNDARY_INDEX.md)

<a name="circuit-note_pair"></a>

### note_pair

<a name="circuit-note_pair-main"></a>

#### main

- [Specification](crates/note_pair/specification/SPECIFICATION.md)
- [Specification Decisions](crates/note_pair/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition List](crates/note_pair/specification/PROPOSITIONS.md)
- [Trust Boundary](crates/note_pair/TRUSTBOUNDARY_INDEX.md)

<a name="circuit-scale_factor"></a>

### scale_factor

<a name="circuit-scale_factor-main"></a>

#### main

- [Specification](crates/scale_factor/specification/SPECIFICATION.md)
- [Specification Decisions](crates/scale_factor/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition List](crates/scale_factor/specification/PROPOSITIONS.md)
- [Trust Boundary](crates/scale_factor/TRUSTBOUNDARY_INDEX.md)

<a name="circuit-secret_commitment"></a>

### secret_commitment

<a name="circuit-secret_commitment-main"></a>

#### main

- [Specification](crates/secret_commitment/specification/SPECIFICATION.md)
- [Specification Decisions](crates/secret_commitment/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition List](crates/secret_commitment/specification/PROPOSITIONS.md)
- [Trust Boundary](crates/secret_commitment/TRUSTBOUNDARY_INDEX.md)

# Our Methodology

We document each formalization step, from the circuit specification to the theorem checked in Lean. This gives the project team and human reviewers a clear view of the trust boundary. They can see what the proof establishes, which assumptions it uses, and which checks the surrounding system must enforce.
