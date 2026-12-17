# Sealed bids and limit orders

## Order band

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
    - [bid_range](#bid_range)
    - [price_band](#price_band)
- [Our Methodology](#our-methodology)

# Overview

## Background

The exchange lets traders prove that a sealed bid or order meets public trading rules. This agent review covers both Noir main functions. It checks whether every successful assignment meets the [owner requirements](docs/specification.md) and whether every valid assignment can return successfully. The statements concern Lampe execution with the supplied private inputs. The exchange verifier, proof system and compiler correctness are outside scope.

In this branch of Order band, we aim to prove soundness and completeness for the circuits in scope. Both claims are derived from the [owner specification](docs/specification.md).

# Coverage

## Target Code and Revision

The agent translated both entries and checked their assignment-level implications in Lean.

The following components were in scope.

- [Order band workspace](Nargo.toml)

The following components were outside the formal verification scope.

- The exchange and verifier mentioned in the [design](docs/specification.md#L3).

The initial review used the following source revisions.

- Order band local main — `5b6bf5abf33226d656a7b412a06995fd51d428ba`

The verification used the following revisions.

- Tested formalization — `4978166e0f819056c70979550210c4b3c2041579` ([verification record](build-parameters.json))

The review used the following repository clone.

- [Local Order band checkout](.)

All file references in this document use Unix-style paths relative to the project’s root directory. Third-party code and dependencies are outside the review scope except where explicitly included.

## Supporting Documentation

The following project documentation was available to the review team.

- [Order band specification](docs/specification.md)

This repository also references the following sources.

- [Replay record](build-parameters.json)

## Circuit List

| Circuit | Pinned source entry |
| --- | --- |
| [bid_range (main)](#circuit-bid_range-main) | [`crates/bid_range/src/main.nr`](crates/bid_range/src/main.nr#L3) |
| [price_band (main)](#circuit-price_band-main) | [`crates/price_band/src/main.nr`](crates/price_band/src/main.nr#L3) |

## Status

**F1 · `price_band` accepts a zero tick.** The [owner requires a positive tick](docs/specification.md#L34). The [entry](crates/price_band/src/main.nr#L3-L23) checks only the product of steps and tick against the price. Lean confirmed that public `(reference, band_bps, tick) = (1, 10000, 0)` and private `(price, width, rest, steps) = (0, 1, 0, 0)` return successfully. This [refutes soundness](crates/price_band/proofs/property_7/TRUSTBOUNDARY.md#case-analysis) for the translated entry. Enforcing `tick > 0` would exclude this case.

**F4 · An interior price can fail.** At reference 101 with 100 basis points and tick 1, price 102 lies within 1.01 units. The [upper comparison](crates/price_band/src/main.nr#L17-L19) floors the width to 1 and then demands a price below 102. Lean [ruled out every successful execution](crates/price_band/proofs/property_12/TRUSTBOUNDARY.md#case-analysis) for this valid assignment. This refutes completeness even with strict endpoints.

**F2 and F3 · Lower endpoints depend on intent.** The agent interpreted “between” and “within” strictly. The [bid circuit](crates/bid_range/proofs/property_1/TRUSTBOUNDARY.md#case-analysis) accepts the floor. The [order circuit](crates/price_band/proofs/property_3/TRUSTBOUNDARY.md#case-analysis) accepts the exact lower distance limit. Confirm whether equality is intended before changing those checks.

The owner supplied the requirements. The [bid decisions](crates/bid_range/specification/SPEC_DECISIONS.md#3-left-out-of-the-ideal-specification) have 1 of 1 interpretation pending human review. The [price decisions](crates/price_band/specification/SPEC_DECISIONS.md#3-left-out-of-the-ideal-specification) have 3 of 3 pending.

The clean Lean build passed. Both sample executions succeeded independently of the proposition totals. The counts include component claims and whole-entry implications, so several rows can reflect one finding. All 17 claims have checked proofs or counterexamples.

The agent modeled the price helpers as the supplied Euclidean quotient, remainder and grid index. The [trust reports](crates/price_band/transpile_lampe/TRUSTBOUNDARY.md) record 102 native decisions inherited from the standard-library environment. Neither entry executes the signature routines that introduce them. Applying the results to deployed proofs requires compiler correspondence and correct public-input binding by the verifier.

| Proposition status | Soundness rows | Completeness rows |
| --- | ---: | ---: |
| Verified | 5 | 5 |
| Verified under logical assumptions | 0 | 0 |
| Partially verified | 0 | 0 |
| Pending without a checked result | 0 | 0 |
| Disproved in the current tables | 5 | 2 |
| **Total** | **10** | **7** |

`bid_range` · [Soundness](crates/bid_range/proofs/property_3/TRUSTBOUNDARY.md#case-analysis) fails under strict endpoints. Every accepted bid is at least the floor and below the cap. [Completeness](crates/bid_range/proofs/property_5/TRUSTBOUNDARY.md#case-analysis) holds for every bid strictly between them. The [sample](crates/bid_range/proofs/satisfiability/TRUSTBOUNDARY.md) succeeds.

`price_band` · [Soundness](crates/price_band/proofs/property_7/TRUSTBOUNDARY.md#case-analysis) fails. Acceptance guarantees a band of at most 10000 basis points, exact quotient and remainder, an inclusive lower and strict upper distance bound, and the tick product. A zero tick forces zero price at the lower endpoint. [Completeness](crates/price_band/proofs/property_12/TRUSTBOUNDARY.md#case-analysis) fails. A valid assignment succeeds exactly when price is below reference plus whole width. The [sample](crates/price_band/proofs/satisfiability/TRUSTBOUNDARY.md) succeeds.

## Dependencies

| Dependency | Pinned source |
| --- | --- |
| Lampe and standard library | [`f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4`](https://github.com/PlanetMacro/lampe/tree/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4) |
| Noir | [`74d6be658e1ad252f87943292ba09bdd4da80bd4`](https://github.com/noir-lang/noir/tree/74d6be658e1ad252f87943292ba09bdd4da80bd4) |
| Lean and libraries | [4.29.1](lean-toolchain) and [Lake pins](lake-manifest.json) |

# Formal Verification

## Regeneration

To rerun the build with an AI agent, open the checkout and ask the agent to follow the build instructions in [AGENTS.md](AGENTS.md).

To run the checks yourself, start at the root of a clean checkout of the revision of this agent review and check your tool versions and build parameters against the [prerequisites](AGENTS.md#prerequisites) and [build record](build-parameters.json).

To check a selected circuit proof, run

```sh
python3 shared_proof_support/helper/global/replay.py check price_band P3.1
```

To regenerate the translations and check all published Lean proofs for the release, run

```sh
python3 shared_proof_support/helper/global/replay.py clean
```

Expect `PASS 7 declarations` for this example and `PASS 67 declarations` for the full check, including six extraction definitions and two satisfiability theorems. Match each row ID to its named declarations in [the build record](build-parameters.json) and its trust report. A checked counterexample confirms the reported failure of the original claim. See the [checkout replay instructions](AGENTS.md#replay).

## Circuits

<a name="circuit-bid_range"></a>

### bid_range

<a name="circuit-bid_range-main"></a>

#### main

- [Specification](crates/bid_range/specification/SPECIFICATION.md)
- [Specification Decisions](crates/bid_range/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition List](crates/bid_range/specification/PROPOSITIONS.md)
- [Trust Boundary](crates/bid_range/TRUSTBOUNDARY_INDEX.md)

<a name="circuit-price_band"></a>

### price_band

<a name="circuit-price_band-main"></a>

#### main

- [Specification](crates/price_band/specification/SPECIFICATION.md)
- [Specification Decisions](crates/price_band/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition List](crates/price_band/specification/PROPOSITIONS.md)
- [Trust Boundary](crates/price_band/TRUSTBOUNDARY_INDEX.md)

# Our Methodology

We document each formalization step, from the circuit specification to the theorem checked in Lean. This gives the project team and human reviewers a clear view of the trust boundary. They can see what the proof establishes, which assumptions it uses, and which checks the surrounding system must enforce.
