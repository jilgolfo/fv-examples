# Propositions for secret_commitment

## Proposition index

The [entry](../src/main.nr#L2) uses v001. Quantifiers cover all [specified assignments](SPECIFICATION.md#10-circuit-statement).

**Satisfiability.** A successful assignment exists. [Case analysis](../proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis)

### Soundness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| P1.1 | **Digest binding**<br>$`R(x,w)\Rightarrow (y=H(a))`$ | Digest binding (P_1) | main | verified | [Case analysis](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) |
| P2.1 | **Unique opening**<br>$`R(x,w)\land R(x^{\prime},w^{\prime})\Rightarrow (a\ne a^{\prime}\Rightarrow y\ne y^{\prime})`$ | Unique opening (P_2) | main | partially verified | [Case analysis](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.1 | **Joint guarantee**<br>$`R_2\Rightarrow S_2`$ | Digest binding (P_1)<br>Unique opening (P_2) | main | partially verified | [Case analysis](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |

### Completeness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| Q1.1 | **Digest binding**<br>$`S(x,w)\Rightarrow (R(x,w))`$ | Digest binding (Q_1) | main | verified | [Case analysis](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) |
| Q2.1 | **Unique opening**<br>$`S_2\Rightarrow (a\ne a^{\prime}\Rightarrow H(a)\ne H(a^{\prime}))`$ | Unique opening (Q_2) | main | verified | [Case analysis](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) |
| Q-shared.1 | **Joint execution**<br>$`S_2\Rightarrow R_2`$ | Digest binding (Q_1)<br>Unique opening (Q_2) | main | verified | [Case analysis](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis) |
