# Propositions for pool_fee

## Proposition index

The [entry](../src/main.nr#L2) uses v001. Quantifiers cover all [specified assignments](SPECIFICATION.md#10-circuit-statement).

**Satisfiability.** A successful assignment exists. [Case analysis](../proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis)

### Soundness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| P1.1 | **Rate cap**<br>$`R(x,w)\Rightarrow (b\le 10000)`$ | Rate cap (P_1) | main | verified | [Case analysis](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) |
| P2.1 | **Whole fee**<br>$`R(x,w)\Rightarrow (c=\lfloor ab/10000\rfloor)`$ | Whole fee (P_2) | main | verified | [Case analysis](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis) |
| P3.1 | **Remainder**<br>$`R(x,w)\Rightarrow (d=ab\bmod 10000)`$ | Remainder (P_3) | main | verified | [Case analysis](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.1 | **Joint guarantee**<br>$`R(x,w)\Rightarrow S(x,w)`$ | Rate cap (P_1)<br>Whole fee (P_2)<br>Remainder (P_3) | main | verified | [Case analysis](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) |

### Completeness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| Q1.1 | **Rate cap**<br>$`S(x,w)\Rightarrow (b\le 10000)`$ | Rate cap (Q_1) | main | verified | [Case analysis](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) |
| Q2.1 | **Whole fee**<br>$`S(x,w)\Rightarrow ([a][b]=[c][10000]+[d])`$ | Whole fee (Q_2) | main | verified | [Case analysis](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis) |
| Q3.1 | **Remainder**<br>$`S(x,w)\Rightarrow (d\lt 10000)`$ | Remainder (Q_3) | main | verified | [Case analysis](../proofs/property_7/TRUSTBOUNDARY.md#case-analysis) |
| Q-shared.1 | **Joint execution**<br>$`S(x,w)\Rightarrow R(x,w)`$ | Rate cap (Q_1)<br>Whole fee (Q_2)<br>Remainder (Q_3) | main | verified | [Case analysis](../proofs/property_8/TRUSTBOUNDARY.md#case-analysis) |
