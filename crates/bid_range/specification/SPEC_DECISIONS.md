# Specification decisions for bid_range

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

## 1. Coverage

The [owner specification](../../../docs/specification.md) defines the types and requirements. Decision IDs identify agent modeling assumptions.

| Requirement | Clause or restriction | Basis |
| --- | --- | --- |
| [§6](SPECIFICATION.md#6-public-inputs) | `floor` unsigned 64 bits | [Owner](../../../docs/specification.md#L8) and [Owner](../../../docs/specification.md#L16) |
| [§6](SPECIFICATION.md#6-public-inputs) | `cap` unsigned 64 bits | [Owner](../../../docs/specification.md#L8) and [Owner](../../../docs/specification.md#L16) |
| [§7](SPECIFICATION.md#7-user-provided-private-inputs) | `bid` unsigned 64 bits | [Owner](../../../docs/specification.md#L8) and [Owner](../../../docs/specification.md#L17) |
| [Bid interval (P_1)](SPECIFICATION.md#p-1) | Strict floor $`R(x,w)\Rightarrow f\lt a`$ | [Owner](../../../docs/specification.md#L21) and [D1](#d1) |
| [Bid interval (P_1)](SPECIFICATION.md#p-1) | Strict cap $`R(x,w)\Rightarrow a\lt c`$ | [Owner](../../../docs/specification.md#L21) and [D1](#d1) |
| [Bid interval (P_1)](SPECIFICATION.md#p-1) | Full soundness $`R(x,w)\Rightarrow S(x,w)`$ | [Owner](../../../docs/specification.md#L10) |
| [Bid interval (Q_1)](SPECIFICATION.md#q-1) | Realize both comparisons $`S(x,w)\Rightarrow f\le a\land a\lt c`$ | [Owner](../../../docs/specification.md#L21) and [D1](#d1) |
| [Bid interval (Q_1)](SPECIFICATION.md#q-1) | Full completeness $`S(x,w)\Rightarrow R(x,w)`$ | [Owner](../../../docs/specification.md#L10) |

## 2. Final interpretations

| ID | Requirement | Adopted interpretation and basis | Effect on scope |
| --- | --- | --- | --- |
| <a name="d1"></a>D1 | Does “between” include either endpoint? [Owner](../../../docs/specification.md#L21) | Agent assumption. Exclude both because neither equality is expressly authorized. | Completeness covers only interior bids. |

## 3. Results and limits

| Proposition | Requirement | Established result or limit | Case analysis |
| --- | --- | --- | --- |
| P1.1 | $`R(x,w)\Rightarrow f\lt a`$ | Disproven. Floor equality passes. | [Trust boundary](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) |
| P1.2 | $`R(x,w)\Rightarrow a\lt c`$ | Verified over the full stated domain. | [Trust boundary](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.1 | $`R(x,w)\Rightarrow S(x,w)`$ | Disproven. The conjunction fails. The established bounds are stated below. | [Trust boundary](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |
| Q1.1 | $`S(x,w)\Rightarrow f\le a\land a\lt c`$ | Verified over the full stated domain. | [Trust boundary](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) |
| Q-shared.1 | $`S(x,w)\Rightarrow R(x,w)`$ | Verified over the full stated domain. | [Trust boundary](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) |

**Soundness.** [P-shared.1](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) is refuted. The [floor is inclusive](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) and the cap is exclusive.

**Completeness.** [Q-shared.1](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) holds over the full specified domain with the same private inputs and no additional hypothesis.
