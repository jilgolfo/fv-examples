# Propositions for scale_factor

## Proposition index

The [entry](../src/main.nr#L2) uses v001. Quantifiers cover all [specified assignments](SPECIFICATION.md#10-circuit-statement).

**Satisfiability.** A successful assignment exists. [Case analysis](../proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis)

### Soundness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| P1.1 | **Scale formula**<br>$`R(x,w)\Rightarrow (y=a^2+1)`$ | Scale formula (P_1) | main | verified | [Case analysis](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) |
| P2.1 | **Nonzero divisor**<br>$`R(x,w)\Rightarrow (y\ne 0)`$ | Nonzero divisor (P_2) | main | disproven | [Case analysis](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.1 | **Joint guarantee**<br>$`R(x,w)\Rightarrow S(x,w)`$ | Scale formula (P_1)<br>Nonzero divisor (P_2) | main | disproven | [Case analysis](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |

### Completeness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| Q1.1 | **Scale formula**<br>$`S(x,w)\Rightarrow (R(x,w))`$ | Scale formula (Q_1) | main | verified | [Case analysis](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) |
| Q2.1 | **Nonzero divisor**<br>$`S(x,w)\Rightarrow (a^2+1\ne 0)`$ | Nonzero divisor (Q_2) | main | verified | [Case analysis](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) |
| Q-shared.1 | **Joint execution**<br>$`S(x,w)\Rightarrow R(x,w)`$ | Scale formula (Q_1)<br>Nonzero divisor (Q_2) | main | verified | [Case analysis](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis) |
