# Specification Decisions for secret_commitment

[Circuit specification](SPECIFICATION.md) · [Proposition list](PROPOSITIONS.md)

An agent wrote this record. No person confirmed a decision unless its row says so. It lists each place where the sources did not fix a requirement and the decision taken there, each part of the ideal specification that the circuit does not meet, and each clause that the agent itself had to correct.

**Human review pending** covers 0 of 0 decisions.

## 1. Coverage of the specification

| Condition | Clause | Fixed by |
| --- | --- | --- |
| ABI | `secret` (a) has domain `[u8; 32]` and is private. | [Owner §9](../../../docs/specification.md#L75-L81) and [conventions](../../../docs/specification.md#L7-L10) |
| ABI | `commitment` (y) has domain `[u8; 32]` and is public. | [Owner §9](../../../docs/specification.md#L75-L81) and [conventions](../../../docs/specification.md#L7-L10) |
| [Digest binding (P_1)](SPECIFICATION.md#p-1) | Each returned byte vector is the BLAKE3 digest. | [Owner §9](../../../docs/specification.md#L75-L81) |
| [Unique opening (P_2)](SPECIFICATION.md#p-2) | Two distinct 32-byte inputs have different commitments. | [Owner §9](../../../docs/specification.md#L75-L81) |
| Joint execution | Keep the same public and private assignments throughout. | [Conventions](../../../docs/specification.md#L10) |

## 2. Gap decisions

None.

## 3. Left out of the ideal specification

The [accepted pair and failed same-digest assignment](../proofs/property_2/Pair.lean#L9-L16) use the all-zero and all-one-byte inputs. Giving both the zero vector’s digest would violate the clause. Lean rejects this assignment. [binding](../proofs/property_1/Facts.lean#L11) proves both digest equations. [residual](../proofs/property_1/Facts.lean#L14) proves that universal separation of accepted pairs is equivalent to injectivity of the modeled hash over 32-byte messages. An equal-size domain and codomain alone do not decide injectivity. Valid pairs can execute independently.

| ID | Row | Ideal clause | Clause that the circuit meets | What an attacker is free to do | Cause | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| W1 | [P2.1](PROPOSITIONS.md) | [Unique opening](SPECIFICATION.md#p-2) $`R(x,w)\land R(x^{\prime},w^{\prime})\Rightarrow (a\ne a^{\prime}\Rightarrow y\ne y^{\prime})`$ | Both digest equations hold. Separation is checked for one pair. | No freedom established. The proposed shared digest is rejected. | not refuted | [claim2](../proofs/property_2/theorem_2.lean#L11) · [residual](../proofs/property_1/Facts.lean#L14) · [pair check](../proofs/property_2/Pair.lean#L13) |
| W2 | [P-shared.1](PROPOSITIONS.md) | [Joint guarantee](SPECIFICATION.md#p-2) $`R_2\Rightarrow S_2`$ | Both digest equations hold. Separation is checked for one pair. | No freedom established. The proposed shared digest is rejected. | not refuted | [claim3](../proofs/property_3/theorem_3.lean#L11) · [residual](../proofs/property_1/Facts.lean#L14) · [pair check](../proofs/property_2/Pair.lean#L13) |
| W-all | [P-shared.1](PROPOSITIONS.md) | $`R_2\Rightarrow S_2`$ | Partially verified. The digest equation holds. Universal injectivity remains open. | Two test inputs have distinct digests. Injectivity over all 32-byte inputs remains open. | not refuted | [claim3](../proofs/property_3/theorem_3.lean#L11) · [binding](../proofs/property_1/Facts.lean#L11) |

## 4. Corrections of this specification

| ID | Earlier clause | Corrected clause | How the error showed | Rows proved again |
| --- | --- | --- | --- | --- |
| C1 | $`S_2\Rightarrow (H(a)\ne H(a^{\prime}))`$ | $`S_2\Rightarrow (a\ne a^{\prime}\Rightarrow H(a)\ne H(a^{\prime}))`$ | The earlier formula required a digest to differ from itself when the same secret and its digest were supplied twice. The [owner requirement](../../../docs/specification.md#L81) applies only to different secrets. The theorem had this guard throughout. | [Q2.1](../proofs/property_5/theorem_5.lean#L11) passed the scoped replay. The identical pair satisfies S₂ and R₂, so the earlier unguarded formula is false. |
