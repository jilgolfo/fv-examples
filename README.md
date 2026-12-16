# Ledger · Settlement circuits formal verification

[Scope](#scope) · [Results](#results) · [Circuits](#circuits) · [Regeneration](#regeneration)

## Scope

The ledger uses nine Noir entries to check settlement values. This agent review covers all nine `main` functions. Soundness asks whether every successful assignment meets the [owner specification](docs/specification.md). Completeness asks whether every specified assignment succeeds with those same public and private values.

- **Source** — [Ledger circuits on main at `035ae05`](Nargo.toml)
- **Verified configuration** — [v001](build-parameters.json)
- **Dependencies** — [Lampe and its locked Noir frontend](https://github.com/PlanetMacro/lampe/blob/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4/Cargo.toml), Rust 1.90.0 and Lean 4.29.1. All entries use the original source without patches.

## Results

**[payout_choice](crates/payout_choice/src/main.nr#L2-L4) accepts a third payout.** The field selector lacks the [required bit check](docs/specification.md#L27-L33). With offers 5 and 9, selector 2 pays 13. [Lean proves](crates/payout_choice/proofs/property_4/TRUSTBOUNDARY.md#case-analysis) that the entry accepts this assignment and that no permitted selector explains the public payout. Distinct public offers and a valid public payout also reveal the selected branch.

- [quota_slot](crates/quota_slot/proofs/property_1/TRUSTBOUNDARY.md#case-analysis) accepts the limit itself. It [rejects zero](crates/quota_slot/proofs/property_2/TRUSTBOUNDARY.md#case-analysis) even with a positive limit.
- [scale_factor](crates/scale_factor/proofs/property_2/TRUSTBOUNDARY.md#case-analysis) can return zero. The square-plus-one formula alone cannot justify division.
- [mid_price](crates/mid_price/proofs/property_6/TRUSTBOUNDARY.md#case-analysis) rejects a valid midpoint when the sum exceeds u64. Two inputs of 2⁶³ suffice.
- [note_pair](crates/note_pair/proofs/property_6/TRUSTBOUNDARY.md#case-analysis) requires increasing order. Notes 5 and 3 cannot be merged in that order even though they are distinct and total 8.
- [allow_list](crates/allow_list/proofs/property_2/TRUSTBOUNDARY.md#case-analysis) admits all four indices. The unconstrained search skips index 3. Lean checks the discrepancy using a separate model of the loop. The compiled witness generator was not tested.
- [secret_commitment](crates/secret_commitment/proofs/property_3/TRUSTBOUNDARY.md#case-analysis) computes the specified digest in the model. The universal claim about distinct secrets remains open. Lean separated [two particular inputs](crates/secret_commitment/proofs/property_2/TRUSTBOUNDARY.md#case-analysis). No collision was established.

The clean replay passed. All nine entries have a successful execution. Five entries meet full soundness and six meet full completeness. Three meet both in the translated relation — `order_total`, `pool_fee` and `allow_list`. Counts below include individual requirements and joint claims, so several rows can reflect one defect.

The [pool fee interpretation](crates/pool_fee/specification/SPEC_DECISIONS.md) assumes floor rounding and a unique Euclidean remainder. These are agent modeling decisions. The proofs use the unpatched Lampe semantics, [native certificate checks](crates/shared_proof_support/NATIVE.md) and a native digest comparison for one pair. Correct extraction, backend correspondence and verifier binding remain external. This agent review establishes no proof-system security or zero-knowledge guarantee. GitHub web rendering was not tested.

| Proposition status | Soundness rows | Completeness rows |
| --- | ---: | ---: |
| Verified | 16 | 18 |
| Verified under logical assumptions | 0 | 0 |
| Partially verified | 2 | 0 |
| Pending without a checked result | 0 | 0 |
| Disproven | 5 | 5 |
| **Total** | **23** | **23** |

## Circuits

### order_total

#### main

The [entry](crates/order_total/src/main.nr#L2) is [satisfiable](crates/order_total/proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis).

**Soundness.** Verified for the exact 64-bit total.

**Completeness.** Verified for every 32-bit price and quantity with their correct total.

- [Specification](crates/order_total/specification/SPECIFICATION.md)
- [Specification decisions](crates/order_total/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition list](crates/order_total/specification/PROPOSITIONS.md)
- [Trust boundary](crates/order_total/TRUSTBOUNDARY_INDEX.md)

### mid_price

#### main

The [entry](crates/mid_price/src/main.nr#L2) is [satisfiable](crates/mid_price/proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis).

**Soundness.** Verified for the floor and parity.

**Completeness.** Disproven. Valid assignments succeed exactly when the sum is below 2⁶⁴.

- [Specification](crates/mid_price/specification/SPECIFICATION.md)
- [Specification decisions](crates/mid_price/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition list](crates/mid_price/specification/PROPOSITIONS.md)
- [Trust boundary](crates/mid_price/TRUSTBOUNDARY_INDEX.md)

### payout_choice

#### main

The [entry](crates/payout_choice/src/main.nr#L2) is [satisfiable](crates/payout_choice/proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis).

**Soundness.** Disproven. Both selector branches hold, but a third payout is possible.

**Completeness.** Verified for both selector values, including equal offers.

- [Specification](crates/payout_choice/specification/SPECIFICATION.md)
- [Specification decisions](crates/payout_choice/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition list](crates/payout_choice/specification/PROPOSITIONS.md)
- [Trust boundary](crates/payout_choice/TRUSTBOUNDARY_INDEX.md)

### quota_slot

#### main

The [entry](crates/quota_slot/src/main.nr#L2) is [satisfiable](crates/quota_slot/proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis).

**Soundness.** Disproven. The circuit accepts slots 1 through the limit inclusive.

**Completeness.** Disproven. Of the valid slots, only zero is refused.

- [Specification](crates/quota_slot/specification/SPECIFICATION.md)
- [Specification decisions](crates/quota_slot/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition list](crates/quota_slot/specification/PROPOSITIONS.md)
- [Trust boundary](crates/quota_slot/TRUSTBOUNDARY_INDEX.md)

### pool_fee

#### main

The [entry](crates/pool_fee/src/main.nr#L2) is [satisfiable](crates/pool_fee/proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis).

**Soundness.** Verified for the rate cap, floor fee and exact remainder under D1 and D2.

**Completeness.** Verified for all assignments under the same interpretation.

- [Specification](crates/pool_fee/specification/SPECIFICATION.md)
- [Specification decisions](crates/pool_fee/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition list](crates/pool_fee/specification/PROPOSITIONS.md)
- [Trust boundary](crates/pool_fee/TRUSTBOUNDARY_INDEX.md)

### allow_list

#### main

The [entry](crates/allow_list/src/main.nr#L2) is [satisfiable](crates/allow_list/proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis).

**Soundness.** Verified for membership among all four entries.

**Completeness.** Verified for the constraints. The supplied search skips the last slot.

- [Specification](crates/allow_list/specification/SPECIFICATION.md)
- [Specification decisions](crates/allow_list/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition list](crates/allow_list/specification/PROPOSITIONS.md)
- [Trust boundary](crates/allow_list/TRUSTBOUNDARY_INDEX.md)

### note_pair

#### main

The [entry](crates/note_pair/src/main.nr#L2) is [satisfiable](crates/note_pair/proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis).

**Soundness.** Verified for distinctness and the field sum.

**Completeness.** Disproven. Valid assignments succeed exactly when first is less than second.

- [Specification](crates/note_pair/specification/SPECIFICATION.md)
- [Specification decisions](crates/note_pair/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition list](crates/note_pair/specification/PROPOSITIONS.md)
- [Trust boundary](crates/note_pair/TRUSTBOUNDARY_INDEX.md)

### scale_factor

#### main

The [entry](crates/scale_factor/src/main.nr#L2) is [satisfiable](crates/scale_factor/proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis).

**Soundness.** Disproven. The square-plus-one formula holds and can return zero.

**Completeness.** Verified for every specified nonzero output.

- [Specification](crates/scale_factor/specification/SPECIFICATION.md)
- [Specification decisions](crates/scale_factor/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition list](crates/scale_factor/specification/PROPOSITIONS.md)
- [Trust boundary](crates/scale_factor/TRUSTBOUNDARY_INDEX.md)

### secret_commitment

#### main

The [entry](crates/secret_commitment/src/main.nr#L2) is [satisfiable](crates/secret_commitment/proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis).

**Soundness.** Partially verified. The digest equation holds. Universal injectivity remains open.

**Completeness.** Verified for each correct digest and for every valid pair.

- [Specification](crates/secret_commitment/specification/SPECIFICATION.md)
- [Specification decisions](crates/secret_commitment/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition list](crates/secret_commitment/specification/PROPOSITIONS.md)
- [Trust boundary](crates/secret_commitment/TRUSTBOUNDARY_INDEX.md)

## Regeneration

Follow the [replay instructions](AGENTS.md#replay) in a clean checkout. Check the [prerequisites](AGENTS.md#prerequisites) and [build parameters](build-parameters.json) first.

To check one result, run

```sh
python3 helper/global/replay.py payout_choice
```

To regenerate the translations and check the release, run

```sh
python3 helper/global/replay.py
```

The full command reports `Checked 111 modules` and `Matched 138 declarations`. The latter count includes 20 translated definitions or environments, nine satisfiability theorems, 46 row theorems and 63 supporting theorems. The scoped command checks 16 modules and matches 45 declarations. Follow each row's trust report to its checked declaration and compare the [kernel inventory](helper/global/kernel.json). A refutation or partial result keeps that status after replay.
