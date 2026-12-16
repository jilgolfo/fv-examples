# Specification decisions for mid_price

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

## 1. Coverage

| Requirement | Clause or restriction | Basis |
| --- | --- | --- |
| ABI | `bid` (a) has domain `u64` and is public. | [Owner §2](../../../docs/specification.md#L19-L25) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `ask` (b) has domain `u64` and is public. | [Owner §2](../../../docs/specification.md#L19-L25) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `mid` (c) has domain `u64` and is public. | [Owner §2](../../../docs/specification.md#L19-L25) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `odd` (d) has domain `bool` and is private. | [Owner §2](../../../docs/specification.md#L19-L25) and [conventions](../../../docs/specification.md#L7-L10) |
| [Rounded midpoint (P_1)](SPECIFICATION.md#p-1) | The public midpoint is the floor of the mathematical average. | [Owner §2](../../../docs/specification.md#L19-L25) |
| [Parity (P_2)](SPECIFICATION.md#p-2) | The private bit equals the parity of the mathematical sum. | [Owner §2](../../../docs/specification.md#L19-L25) |
| Joint execution | Keep the same public and private assignments throughout. | [Conventions](../../../docs/specification.md#L10) |

## 2. Final interpretations

The cited sources specify every requirement. No additional interpretation was needed.

## 3. Results and limits

| Proposition | Requirement | Established result or limit | Case analysis |
| --- | --- | --- | --- |
| Q1.1 | $`S(x,w)\Rightarrow (a+b\lt 2^{64})`$ | The u64 addition rejects a valid midpoint when bid and ask are both 2⁶³. | [Trust boundary](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) |
| Q-shared.1 | $`S(x,w)\Rightarrow R(x,w)`$ | The u64 addition rejects a valid midpoint when bid and ask are both 2⁶³. | [Trust boundary](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis) |

**Soundness.** Verified for the floor and parity. [P-shared.1](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis)

**Completeness.** Disproven. Valid assignments succeed exactly when the sum is below 2⁶⁴. [Q-shared.1](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis)
