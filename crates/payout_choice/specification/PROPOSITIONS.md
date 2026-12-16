# Propositions for payout_choice

## Proposition index

The [entry](../src/main.nr#L2) uses v001. Quantifiers cover all [specified assignments](SPECIFICATION.md#10-circuit-statement).

**Satisfiability.** A successful assignment exists. [Case analysis](../proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis)

### Soundness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| P1.1 | **Selector domain**<br>$`R(x,w)\Rightarrow (d\in\{0,1\})`$ | Selector domain (P_1) | main | disproven | [Case analysis](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) |
| P2.1 | **First offer**<br>$`R(x,w)\Rightarrow (d=0\Rightarrow c=a)`$ | First offer (P_2) | main | verified | [Case analysis](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis) |
| P3.1 | **Second offer**<br>$`R(x,w)\Rightarrow (d=1\Rightarrow c=b)`$ | Second offer (P_3) | main | verified | [Case analysis](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.1 | **Joint guarantee**<br>$`R(x,w)\Rightarrow S(x,w)`$ | Selector domain (P_1)<br>First offer (P_2)<br>Second offer (P_3) | main | disproven | [Case analysis](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) |

### Completeness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| Q1.1 | **Selector domain**<br>$`S(x,w)\Rightarrow (d=0\lor d=1)`$ | Selector domain (Q_1) | main | verified | [Case analysis](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) |
| Q2.1 | **First offer**<br>$`S(x,w)\Rightarrow (d=0\Rightarrow c=a+d(b-a))`$ | First offer (Q_2) | main | verified | [Case analysis](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis) |
| Q3.1 | **Second offer**<br>$`S(x,w)\Rightarrow (d=1\Rightarrow c=a+d(b-a))`$ | Second offer (Q_3) | main | verified | [Case analysis](../proofs/property_7/TRUSTBOUNDARY.md#case-analysis) |
| Q-shared.1 | **Joint execution**<br>$`S(x,w)\Rightarrow R(x,w)`$ | Selector domain (Q_1)<br>First offer (Q_2)<br>Second offer (Q_3) | main | verified | [Case analysis](../proofs/property_8/TRUSTBOUNDARY.md#case-analysis) |
