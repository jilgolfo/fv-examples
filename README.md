# Order band · Sealed bids and limit orders formal verification

[Scope](#scope) · [Results](#results) · [Circuits](#circuits) · [Regeneration](#regeneration)

## Scope

The exchange lets traders prove that a sealed bid or order meets public trading rules. This agent review covers both Noir main functions. It checks whether every successful assignment meets the [owner requirements](docs/specification.md) and whether every valid assignment can return successfully. The statements concern Lampe execution with the supplied private inputs. The exchange verifier, proof system and compiler correctness are outside scope.

- **Source** — [Order band main at `5b6bf5abf33226d656a7b412a06995fd51d428ba`](Nargo.toml)
- **Verified configuration** — [v001](build-parameters.json)
- **Dependencies** — [Lampe and its standard library](https://github.com/PlanetMacro/lampe/tree/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4), [Noir frontend](https://github.com/noir-lang/noir/tree/74d6be658e1ad252f87943292ba09bdd4da80bd4), [Lean 4.29.1](lean-toolchain) and [locked dependencies](lake-manifest.json). No compatibility patches.

## Results

**F1 · `price_band` accepts a zero tick.** The [owner requires a positive tick](docs/specification.md#L34). The [entry](crates/price_band/src/main.nr#L3-L23) checks only the product of steps and tick against the price. Lean confirmed that public `(reference, band_bps, tick) = (1, 10000, 0)` and private `(price, width, rest, steps) = (0, 1, 0, 0)` return successfully. This [refutes soundness](crates/price_band/proofs/property_7/TRUSTBOUNDARY.md#case-analysis) for the translated entry. Enforcing `tick > 0` would exclude this case.

**F4 · An interior price can fail.** At reference 101 with 100 basis points and tick 1, price 102 lies within 1.01 units. The [upper comparison](crates/price_band/src/main.nr#L17-L19) floors the width to 1 and then demands a price below 102. Lean [ruled out every successful execution](crates/price_band/proofs/property_12/TRUSTBOUNDARY.md#case-analysis) for this valid assignment. This refutes completeness even with strict endpoints. Comparing the scaled absolute distance to the full product of reference and basis points would avoid that rounding loss.

**F2 and F3 · Lower endpoints depend on intent.** The agent interpreted “between” and “within” strictly. The [bid circuit](crates/bid_range/proofs/property_1/TRUSTBOUNDARY.md#case-analysis) accepts the floor. The [order circuit](crates/price_band/proofs/property_3/TRUSTBOUNDARY.md#case-analysis) accepts the exact lower distance limit. Confirm whether equality is intended before changing those checks.

The clean Lean build passed. Both sample executions succeeded independently of the proposition totals. The counts include component claims and whole-entry implications, so several rows can reflect one finding. All 17 claims have checked proofs or counterexamples.

The agent modeled the price helpers as the supplied Euclidean quotient, remainder and grid index. The [trust reports](crates/price_band/transpile_lampe/TRUSTBOUNDARY.md) record 102 native decisions inherited from the standard-library environment. Neither entry executes the signature routines that introduce them. Applying the results to deployed proofs requires compiler correspondence and correct public-input binding by the verifier.

| Proposition status | Soundness rows | Completeness rows |
| --- | ---: | ---: |
| Verified | 5 | 5 |
| Verified under logical assumptions | 0 | 0 |
| Partially verified | 0 | 0 |
| Pending without a checked result | 0 | 0 |
| Disproven | 5 | 2 |
| **Total** | **10** | **7** |

## Circuits

### bid_range

#### main

[Source](crates/bid_range/src/main.nr#L3) · [Soundness](crates/bid_range/proofs/property_3/TRUSTBOUNDARY.md#case-analysis) fails under strict endpoints. Every accepted bid is at least the floor and below the cap. [Completeness](crates/bid_range/proofs/property_5/TRUSTBOUNDARY.md#case-analysis) holds for every bid strictly between them. The [sample](crates/bid_range/proofs/satisfiability/TRUSTBOUNDARY.md) succeeds.

- [Specification](crates/bid_range/specification/SPECIFICATION.md)
- [Specification decisions](crates/bid_range/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition list](crates/bid_range/specification/PROPOSITIONS.md)
- [Trust boundary](crates/bid_range/TRUSTBOUNDARY_INDEX.md)

### price_band

#### main

[Source](crates/price_band/src/main.nr#L3) · [Soundness](crates/price_band/proofs/property_7/TRUSTBOUNDARY.md#case-analysis) fails. Acceptance guarantees a band of at most 10000 basis points, exact quotient and remainder, an inclusive lower and strict upper distance bound, and the tick product. A zero tick forces zero price at the lower endpoint. [Completeness](crates/price_band/proofs/property_12/TRUSTBOUNDARY.md#case-analysis) fails. A valid assignment succeeds exactly when price is below reference plus whole width. The [sample](crates/price_band/proofs/satisfiability/TRUSTBOUNDARY.md) succeeds.

- [Specification](crates/price_band/specification/SPECIFICATION.md)
- [Specification decisions](crates/price_band/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition list](crates/price_band/specification/PROPOSITIONS.md)
- [Trust boundary](crates/price_band/TRUSTBOUNDARY_INDEX.md)

## Regeneration

Follow the [replay instructions](AGENTS.md#replay) in a clean checkout. Check the [prerequisites](AGENTS.md#prerequisites) and [build parameters](build-parameters.json) first.

To check one result, run

```sh
python3 shared_proof_support/helper/global/replay.py check price_band P3.1
```

To regenerate the translations and check the release, run

```sh
python3 shared_proof_support/helper/global/replay.py clean
```

Expect `PASS 7 declarations` for this example and `PASS 67 declarations` for the full check, including six extraction definitions and two satisfiability theorems. Match each row ID to its named declarations in [the build record](build-parameters.json) and its trust report. A checked counterexample confirms the reported failure of the original claim.
