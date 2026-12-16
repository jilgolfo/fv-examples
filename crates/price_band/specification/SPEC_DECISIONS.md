# Specification decisions for price_band

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

## 1. Coverage

The [owner specification](../../../docs/specification.md) defines the types and requirements. Decision IDs identify agent modeling assumptions.

| Requirement | Clause or restriction | Basis |
| --- | --- | --- |
| [§6](SPECIFICATION.md#6-public-inputs) | `reference` unsigned 32 bits | [Owner](../../../docs/specification.md#L8) and [Owner](../../../docs/specification.md#L27) |
| [§6](SPECIFICATION.md#6-public-inputs) | `band_bps` unsigned 32 bits | [Owner](../../../docs/specification.md#L8) and [Owner](../../../docs/specification.md#L27) |
| [§6](SPECIFICATION.md#6-public-inputs) | `tick` unsigned 32 bits | [Owner](../../../docs/specification.md#L8) and [Owner](../../../docs/specification.md#L27) |
| [§7](SPECIFICATION.md#7-user-provided-private-inputs) | `price` unsigned 32 bits | [Owner](../../../docs/specification.md#L8) and [Owner](../../../docs/specification.md#L28) |
| [§7](SPECIFICATION.md#7-user-provided-private-inputs) | `width` unsigned 32 bits | [Owner](../../../docs/specification.md#L8) and [Owner](../../../docs/specification.md#L28) |
| [§7](SPECIFICATION.md#7-user-provided-private-inputs) | `rest` unsigned 32 bits | [Owner](../../../docs/specification.md#L8) and [Owner](../../../docs/specification.md#L28) |
| [§7](SPECIFICATION.md#7-user-provided-private-inputs) | `steps` unsigned 32 bits | [Owner](../../../docs/specification.md#L8) and [Owner](../../../docs/specification.md#L28) |
| [Rate limit (P_1)](SPECIFICATION.md#p-1) | Rate limit $`R(x,w)\Rightarrow b\le B`$ | [Owner](../../../docs/specification.md#L32) |
| [Band and helpers (P_2)](SPECIFICATION.md#p-2) | Canonical division $`R(x,w)\Rightarrow d\lt B\land rb=mB+d`$ | [Owner](../../../docs/specification.md#L28) and [D2](#d2) |
| [Band and helpers (P_2)](SPECIFICATION.md#p-2) | Strict lower edge $`R(x,w)\Rightarrow r\lt a+m`$ | [Owner](../../../docs/specification.md#L33) and [D1](#d1) |
| [Band and helpers (P_2)](SPECIFICATION.md#p-2) | Strict upper edge $`R(x,w)\Rightarrow a\lt r+m`$ | [Owner](../../../docs/specification.md#L33) and [D1](#d1) |
| [Tick grid (P_3)](SPECIFICATION.md#p-3) | Positive tick $`R(x,w)\Rightarrow 0\lt h`$ | [Owner](../../../docs/specification.md#L34) |
| [Tick grid (P_3)](SPECIFICATION.md#p-3) | Tick count and divisibility $`R(x,w)\Rightarrow a=sh`$ | [Owner](../../../docs/specification.md#L34) and [D2](#d2) |
| [Rate limit (P_1)](SPECIFICATION.md#p-1) · [Band and helpers (P_2)](SPECIFICATION.md#p-2) · [Tick grid (P_3)](SPECIFICATION.md#p-3) | Full soundness $`R(x,w)\Rightarrow S(x,w)`$ | [Owner](../../../docs/specification.md#L10) |
| [Rate limit (Q_1)](SPECIFICATION.md#q-1) | Pass rate check $`S(x,w)\Rightarrow b\le B`$ | [Owner](../../../docs/specification.md#L32) |
| [Band and helpers (Q_2)](SPECIFICATION.md#q-2) | Realize division $`S(x,w)\Rightarrow d\lt B\land rb=mB+d`$ | [Owner](../../../docs/specification.md#L28) and [D2](#d2) |
| [Band and helpers (Q_2)](SPECIFICATION.md#q-2) | Safe band comparisons $`S(x,w)\Rightarrow m\le r\land r\le a+m\land a\lt r+m`$ | [Owner](../../../docs/specification.md#L33) and [D1](#d1) |
| [Tick grid (Q_3)](SPECIFICATION.md#q-3) | Realize tick product $`S(x,w)\Rightarrow a=sh`$ | [Owner](../../../docs/specification.md#L34) and [D2](#d2) |
| [Rate limit (Q_1)](SPECIFICATION.md#q-1) · [Band and helpers (Q_2)](SPECIFICATION.md#q-2) · [Tick grid (Q_3)](SPECIFICATION.md#q-3) | Full completeness $`S(x,w)\Rightarrow R(x,w)`$ | [Owner](../../../docs/specification.md#L10) |

## 2. Final interpretations

| ID | Requirement | Adopted interpretation and basis | Effect on scope |
| --- | --- | --- | --- |
| <a name="d1"></a>D1 | How does “within” treat endpoint equality and fractions? [Owner](../../../docs/specification.md#L33) | Agent assumption. Use the open interval after rounding the radius down. This excludes unconfirmed endpoint prices and keeps the band symmetric in whole price units. | Completeness covers only the interior. A radius below one unit admits no price. |
| <a name="d2"></a>D2 | Which helper assignments represent a price? [Owner](../../../docs/specification.md#L28) | Agent assumption. Require the unique Euclidean decomposition and exact tick count. The helpers are private inputs. Only the canonical representation rules out unrelated assignments. | Only the canonical encoding requires acceptance. |

## 3. Results and limits

| Proposition | Requirement | Established result or limit | Case analysis |
| --- | --- | --- | --- |
| P1.1 | $`R(x,w)\Rightarrow b\le B`$ | Verified over the full stated domain. | [Trust boundary](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) |
| P2.1 | $`R(x,w)\Rightarrow d\lt B\land rb=mB+d`$ | Verified over the full stated domain. | [Trust boundary](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis) |
| P2.2 | $`R(x,w)\Rightarrow r\lt a+m`$ | Disproven. Lower equality passes. | [Trust boundary](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |
| P2.3 | $`R(x,w)\Rightarrow a\lt r+m`$ | Verified over the full stated domain. | [Trust boundary](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) |
| P3.1 | $`R(x,w)\Rightarrow 0\lt h`$ | Disproven. A zero tick passes with price zero, positive reference, width equal to reference, rate 10000 and remainder zero. | [Trust boundary](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) |
| P3.2 | $`R(x,w)\Rightarrow a=sh`$ | Verified over the full stated domain. | [Trust boundary](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.1 | $`R(x,w)\Rightarrow S(x,w)`$ | Disproven. The conjunction fails. The established bounds are stated below. | [Trust boundary](../proofs/property_7/TRUSTBOUNDARY.md#case-analysis) |
| Q1.1 | $`S(x,w)\Rightarrow b\le B`$ | Verified over the full stated domain. | [Trust boundary](../proofs/property_8/TRUSTBOUNDARY.md#case-analysis) |
| Q2.1 | $`S(x,w)\Rightarrow d\lt B\land rb=mB+d`$ | Verified over the full stated domain. | [Trust boundary](../proofs/property_9/TRUSTBOUNDARY.md#case-analysis) |
| Q2.2 | $`S(x,w)\Rightarrow m\le r\land r\le a+m\land a\lt r+m`$ | Verified over the full stated domain. | [Trust boundary](../proofs/property_10/TRUSTBOUNDARY.md#case-analysis) |
| Q3.1 | $`S(x,w)\Rightarrow a=sh`$ | Verified over the full stated domain. | [Trust boundary](../proofs/property_11/TRUSTBOUNDARY.md#case-analysis) |
| Q-shared.1 | $`S(x,w)\Rightarrow R(x,w)`$ | Verified over the full stated domain. | [Trust boundary](../proofs/property_12/TRUSTBOUNDARY.md#case-analysis) |

**Soundness.** [P-shared.1](../proofs/property_7/TRUSTBOUNDARY.md#case-analysis) is refuted. The [lower edge is inclusive](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) and the upper edge is exclusive. The rate, decomposition and grid equality hold. A [zero tick](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) is possible only at zero price with a positive reference, full-width band and zero remainder.

**Completeness.** [Q-shared.1](../proofs/property_12/TRUSTBOUNDARY.md#case-analysis) holds over the full specified domain with the same private inputs and no additional hypothesis.
