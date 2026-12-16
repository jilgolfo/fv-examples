# Propositions for mid_price

## Proposition index

The [entry](../src/main.nr#L2) uses v001. Quantifiers cover all [specified assignments](SPECIFICATION.md#10-circuit-statement).

**Satisfiability.** A successful assignment exists. [Case analysis](../proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis)

### Soundness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| P1.1 | **Rounded midpoint**<br>$`R(x,w)\Rightarrow (c=\lfloor (a+b)/2\rfloor)`$ | Rounded midpoint (P_1) | main | verified | [Case analysis](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) |
| P2.1 | **Parity**<br>$`R(x,w)\Rightarrow (d=(a+b)\bmod 2)`$ | Parity (P_2) | main | verified | [Case analysis](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.1 | **Joint guarantee**<br>$`R(x,w)\Rightarrow S(x,w)`$ | Rounded midpoint (P_1)<br>Parity (P_2) | main | verified | [Case analysis](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |

### Completeness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| Q1.1 | **Rounded midpoint**<br>$`S(x,w)\Rightarrow (a+b\lt 2^{64})`$ | Rounded midpoint (Q_1) | main | disproven | [Case analysis](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) |
| Q2.1 | **Parity**<br>$`S(x,w)\Rightarrow (2c+d=a+b)`$ | Parity (Q_2) | main | verified | [Case analysis](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) |
| Q-shared.1 | **Joint execution**<br>$`S(x,w)\Rightarrow R(x,w)`$ | Rounded midpoint (Q_1)<br>Parity (Q_2) | main | disproven | [Case analysis](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis) |
