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

Traders prove that a sealed bid or order meets the exchange’s price rules without disclosing its price to the verifier.

This agent review checked the two generated Lean functions, their sample assignments and the implications between acceptance and the intended rules.

In this branch of Order band, we aim to prove soundness and completeness for the circuits in scope. Both claims derive from the [owner specification](docs/specification.md), with the modeling decisions linked below.

# Coverage

## Target Code and Revision

Lean checked each complete ABI, including helper values, from the empty state to a unit return.

The following components were in scope.

- [Order band workspace](Nargo.toml)

The following components were outside the formal verification scope.

- [Exchange and verifier contract](docs/specification.md#L3)

The initial review used the following source revisions.

- Order band, local `main` — [`5b6bf5abf33226d656a7b412a06995fd51d428ba`](Nargo.toml)

The verification used the following revisions.

- Lean formalization v001 — `291c5caaad748427c642d79e32d56693a9a4806a` ([verification record](build-parameters.json))

The review used the following repository clone.

- [Local Order band checkout](./)

All file references in this document use Unix-style paths relative to the project’s root directory. Third-party code and dependencies are outside the review scope except where explicitly included.

## Supporting Documentation

The following project documentation was available to the review team.

- [Order band specification](docs/specification.md)

This repository also references the following sources.

- [Verification record](build-parameters.json)

## Circuit List

| Circuit | Pinned source entry |
| --- | --- |
| [bid_range (main)](#circuit-bid_range-main) | [`crates/bid_range/src/main.nr`](crates/bid_range/src/main.nr#L3) |
| [price_band (main)](#circuit-price_band-main) | [`crates/price_band/src/main.nr`](crates/price_band/src/main.nr#L3) |

## Status

**F1 · `price_band` accepts a zero tick.** The [owner requires a positive tick](docs/specification.md#L34). The [grid assertion](crates/price_band/src/main.nr#L21-L22) checks only the product. Lean [confirmed acceptance](crates/price_band/proofs/property_5/TRUSTBOUNDARY.md#case-analysis) for reference 1, band 10000, tick 0, price 0, width 1, remainder 0 and steps 0. Every accepted zero-tick order has a positive reference, a full-width band and zero price and remainder. Enforce `tick > 0` in the circuit. No deployed verifier was reviewed.

The owner supplied the requirements. The agent adopted strict endpoints, a whole-unit radius rounded down, and canonical helpers. Human review is pending for one of one bid decisions and two of two order decisions.

- [Bid W1](crates/bid_range/specification/SPEC_DECISIONS.md#3-left-out-of-the-ideal-specification) permits a bid at the floor.
- [Order W1](crates/price_band/specification/SPEC_DECISIONS.md#3-left-out-of-the-ideal-specification) permits an order at the lower edge.
- [Order W2](crates/price_band/specification/SPEC_DECISIONS.md#3-left-out-of-the-ideal-specification) permits a zero tick in the case above.

The clean Lean build passed. Both sample assignments return unit successfully. Both full soundness claims are refuted under the adopted interpretations. Both full completeness claims hold for every specified assignment with no additional logical premise. The five disproven rows count three individual clauses and two composition claims.

| Proposition status | Soundness rows | Completeness rows |
| --- | ---: | ---: |
| Verified | 5 | 7 |
| Verified under logical assumptions | 0 | 0 |
| Partially verified | 0 | 0 |
| Pending without a checked result | 0 | 0 |
| Disproved in the current tables | 5 | 0 |
| **Total** | **10** | **7** |

The proofs concern successful execution of the unpatched Lampe entries for fixed public and private ABI assignments. They cover every Lampe prime, including BN254. Transfer to deployed proofs depends on the compiler, proof backend and verifier binding the right public values and key. The agent review does not establish privacy or deployment behavior. See the [bid composition](crates/bid_range/proofs/property_3/TRUSTBOUNDARY.md#case-analysis) and [order composition](crates/price_band/proofs/property_7/TRUSTBOUNDARY.md#case-analysis).

## Dependencies

| Dependency | Pinned source |
| --- | --- |
| Lampe, runtime and standard library | [`f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4`](https://github.com/PlanetMacro/lampe/tree/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4) |
| Noir frontend | [`74d6be658e1ad252f87943292ba09bdd4da80bd4`](https://github.com/noir-lang/noir/tree/74d6be658e1ad252f87943292ba09bdd4da80bd4) |
| Lean and Lake | [Lean 4.29.1](lean-toolchain) |
| Mathlib and transitive dependencies | [Lake pins](crates/bid_range/transpile_lampe/lake-manifest.json) |

# Formal Verification

## Regeneration

To rerun the build with an AI agent, open the checkout and ask the agent to follow the build instructions in [AGENTS.md](AGENTS.md).

To run the checks yourself, start at the root of a clean checkout of the revision of this agent review and check your tool versions and build parameters against the [prerequisites](AGENTS.md#prerequisites) and [build record](build-parameters.json).

To check a selected circuit proof, run

```sh
bash helper/global/check.sh price_band 5
```

To regenerate the translations and check all published Lean proofs for the release, run

```sh
bash helper/global/check.sh all
```

Expect `PASS 74 declarations in 25 proof modules and 2 translations`. The 74 comprise six generated declarations, two satisfiability theorems, 17 proposition results and 49 supporting declarations. Match the kernel names to the row IDs and theorem paths in the build record. Each proposition links to the corresponding trust report. A successful replay includes proofs of refutations. See the [checkout replay instructions](AGENTS.md#replay).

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
