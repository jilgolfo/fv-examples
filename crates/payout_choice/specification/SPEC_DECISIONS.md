# Specification decisions for payout_choice

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

## 1. Coverage

| Requirement | Clause or restriction | Basis |
| --- | --- | --- |
| ABI | `first` (a) has domain `Field` and is public. | [Owner §3](../../../docs/specification.md#L27-L33) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `second` (b) has domain `Field` and is public. | [Owner §3](../../../docs/specification.md#L27-L33) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `take_second` (d) has domain `Field` and is private. | [Owner §3](../../../docs/specification.md#L27-L33) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `chosen` (c) has domain `Field` and is public. | [Owner §3](../../../docs/specification.md#L27-L33) and [conventions](../../../docs/specification.md#L7-L10) |
| [Selector domain (P_1)](SPECIFICATION.md#p-1) | The supplied field selector is binary. | [Owner §3](../../../docs/specification.md#L27-L33) |
| [First offer (P_2)](SPECIFICATION.md#p-2) | A zero selector pays the first amount. | [Owner §3](../../../docs/specification.md#L27-L33) |
| [Second offer (P_3)](SPECIFICATION.md#p-3) | A one selector pays the second amount. | [Owner §3](../../../docs/specification.md#L27-L33) |
| Joint execution | Keep the same public and private assignments throughout. | [Conventions](../../../docs/specification.md#L10) |

## 2. Final interpretations

The cited sources specify every requirement. No additional interpretation was needed.

## 3. Results and limits

| Proposition | Requirement | Established result or limit | Case analysis |
| --- | --- | --- | --- |
| P1.1 | $`R(x,w)\Rightarrow (d\in\{0,1\})`$ | The selector lacks a bit check. Selector 2 pays 13 from offers 5 and 9. | [Trust boundary](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.1 | $`R(x,w)\Rightarrow S(x,w)`$ | The selector lacks a bit check. Selector 2 pays 13 from offers 5 and 9. | [Trust boundary](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) |

**Soundness.** Disproven. Both selector branches hold, but a third payout is possible. [P-shared.1](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis)

**Completeness.** Verified for both selector values, including equal offers. [Q-shared.1](../proofs/property_8/TRUSTBOUNDARY.md#case-analysis)
