# Specification decisions for secret_commitment

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

## 1. Coverage

| Requirement | Clause or restriction | Basis |
| --- | --- | --- |
| ABI | `secret` (a) has domain `[u8; 32]` and is private. | [Owner §9](../../../docs/specification.md#L75-L81) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `commitment` (y) has domain `[u8; 32]` and is public. | [Owner §9](../../../docs/specification.md#L75-L81) and [conventions](../../../docs/specification.md#L7-L10) |
| [Digest binding (P_1)](SPECIFICATION.md#p-1) | Each returned byte vector is the BLAKE3 digest. | [Owner §9](../../../docs/specification.md#L75-L81) |
| [Unique opening (P_2)](SPECIFICATION.md#p-2) | Two distinct 32-byte inputs have different commitments. | [Owner §9](../../../docs/specification.md#L75-L81) |
| Joint execution | Keep the same public and private assignments throughout. | [Conventions](../../../docs/specification.md#L10) |

## 2. Final interpretations

The cited sources specify every requirement. No additional interpretation was needed.

## 3. Results and limits

| Proposition | Requirement | Established result or limit | Case analysis |
| --- | --- | --- | --- |
| P2.1 | $`R(x,w)\land R(x^{\prime},w^{\prime})\Rightarrow (a\ne a^{\prime}\Rightarrow y\ne y^{\prime})`$ | Two test inputs have distinct digests. Injectivity over all 32-byte inputs remains open. | [Trust boundary](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.1 | $`R_2\Rightarrow S_2`$ | Two test inputs have distinct digests. Injectivity over all 32-byte inputs remains open. | [Trust boundary](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |

**Soundness.** Partially verified. The digest equation holds. Universal injectivity remains open. [P-shared.1](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis)

**Completeness.** Verified for each correct digest and for every valid pair. [Q-shared.1](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis)
