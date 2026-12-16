# Order band · Sealed bids and limit orders formal verification

[Scope](#scope) · [Results](#results) · [Circuits](#circuits) · [Regeneration](#regeneration)

## Scope

Traders prove that a sealed bid or order meets the exchange’s price rules without disclosing its price to the verifier. This agent review checks the `bid_range` and `price_band` entry points against the [owner specification](docs/specification.md). Soundness asks whether every accepted assignment meets the requirements. Completeness asks whether every qualifying assignment can succeed.

- **Source** — [Order band main at `5b6bf5abf33226d656a7b412a06995fd51d428ba`](Nargo.toml)
- **Verified configuration** — [v001 and input hashes](build-parameters.json)
- **Dependencies** — [Lampe](https://github.com/PlanetMacro/lampe/tree/f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4), [Noir frontend](https://github.com/noir-lang/noir/tree/74d6be658e1ad252f87943292ba09bdd4da80bd4), [Lean 4.29.1](lean-toolchain) and [locked Lake packages](crates/price_band/transpile_lampe/lake-manifest.json). No patches.

## Results

**F1 · `price_band` accepts a zero tick.** The [owner requires a positive tick](docs/specification.md#L34). The [grid assertion](crates/price_band/src/main.nr#L21-L22) checks only the product. Lean [confirmed acceptance](crates/price_band/proofs/property_5/TRUSTBOUNDARY.md#case-analysis) for reference 1, band 10000, tick 0, price 0, width 1, remainder 0 and steps 0. Every accepted zero-tick order has a positive reference, a full-width band and zero price and remainder. Enforce `tick > 0` in the circuit. No deployed verifier was reviewed.

**Endpoint findings depend on interpretation.** The owner leaves “between” and “within” open. The agent modeled strict endpoints, a whole-unit radius rounded down and canonical helper values. Both circuits accept the lower endpoint and exclude the upper one.

The clean Lean build passed. Both sample assignments return unit successfully. Both full soundness claims are refuted under the adopted interpretations. Both full completeness claims hold for every specified assignment with no additional logical premise. The five disproven rows count three individual clauses and two composition claims.

| Proposition status | Soundness rows | Completeness rows |
| --- | ---: | ---: |
| Verified | 5 | 7 |
| Verified under logical assumptions | 0 | 0 |
| Partially verified | 0 | 0 |
| Pending without a checked result | 0 | 0 |
| Disproven | 5 | 0 |
| **Total** | **10** | **7** |

The proofs concern successful execution of the unpatched Lampe entries for fixed public and private ABI assignments. They cover every Lampe prime, including BN254. Transfer to deployed proofs depends on the compiler, proof backend and verifier binding the right public values and key. The agent review does not establish privacy or deployment behavior.

## Circuits

### bid_range

#### main

The [entry](crates/bid_range/src/main.nr#L3) is satisfiable and complete over the specified domain. Full soundness is refuted. The [floor is inclusive](crates/bid_range/proofs/property_1/TRUSTBOUNDARY.md#case-analysis) and the cap is exclusive.

- [Specification](crates/bid_range/specification/SPECIFICATION.md)
- [Specification decisions](crates/bid_range/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition list](crates/bid_range/specification/PROPOSITIONS.md)
- [Trust boundary](crates/bid_range/TRUSTBOUNDARY_INDEX.md)

### price_band

#### main

The [entry](crates/price_band/src/main.nr#L3) is satisfiable and complete over the specified domain. Full soundness is refuted. The [lower edge is inclusive](crates/price_band/proofs/property_3/TRUSTBOUNDARY.md#case-analysis) and the upper edge is exclusive. The rate, decomposition and grid equality hold. A [zero tick](crates/price_band/proofs/property_5/TRUSTBOUNDARY.md#case-analysis) is possible only at zero price with a positive reference, full-width band and zero remainder.

- [Specification](crates/price_band/specification/SPECIFICATION.md)
- [Specification decisions](crates/price_band/specification/SPEC_DECISIONS.md)
- Patches (unpatched)
- [Proposition list](crates/price_band/specification/PROPOSITIONS.md)
- [Trust boundary](crates/price_band/TRUSTBOUNDARY_INDEX.md)

## Regeneration

Follow the [replay instructions](AGENTS.md#replay) in a clean checkout. Check the [prerequisites](AGENTS.md#prerequisites) and [build parameters](build-parameters.json) first.

To check one result, run

```sh
bash helper/global/check.sh price_band 5
```

To regenerate the translations and check the release, run

```sh
bash helper/global/check.sh all
```

Expect `PASS 74 declarations in 25 proof modules and 2 translations`. The 74 comprise six generated declarations, two satisfiability theorems, 17 proposition results and 49 supporting declarations. Match the kernel names to the row IDs and theorem paths in the build record. Each proposition links to the corresponding trust report. A successful replay includes proofs of refutations.
