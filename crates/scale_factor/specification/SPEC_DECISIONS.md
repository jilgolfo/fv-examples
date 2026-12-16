# Specification decisions for scale_factor

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

## 1. Coverage

| Requirement | Clause or restriction | Basis |
| --- | --- | --- |
| ABI | `x` (a) has domain `Field` and is private. | [Owner §8](../../../docs/specification.md#L67-L73) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `scale` (y) has domain `Field` and is public. | [Owner §8](../../../docs/specification.md#L67-L73) and [conventions](../../../docs/specification.md#L7-L10) |
| [Scale formula (P_1)](SPECIFICATION.md#p-1) | The returned scale is the square plus one. | [Owner §8](../../../docs/specification.md#L67-L73) |
| [Nonzero divisor (P_2)](SPECIFICATION.md#p-2) | The returned divisor cannot vanish. | [Owner §8](../../../docs/specification.md#L67-L73) |
| Joint execution | Keep the same public and private assignments throughout. | [Conventions](../../../docs/specification.md#L10) |

## 2. Final interpretations

The cited sources specify every requirement. No additional interpretation was needed.

## 3. Results and limits

| Proposition | Requirement | Established result or limit | Case analysis |
| --- | --- | --- | --- |
| P2.1 | $`R(x,w)\Rightarrow (y\ne 0)`$ | The return lacks a nonzero check. A square root of minus one gives scale zero. | [Trust boundary](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.1 | $`R(x,w)\Rightarrow S(x,w)`$ | The return lacks a nonzero check. A square root of minus one gives scale zero. | [Trust boundary](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |

**Soundness.** Disproven. The square-plus-one formula holds and can return zero. [P-shared.1](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis)

**Completeness.** Verified for every specified nonzero output. [Q-shared.1](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis)
