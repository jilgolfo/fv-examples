# Propositions for price_band

## Proposition index

For v001 main, each row quantifies over the full typed ABI. R means successful return and S means all intended clauses in [§10](SPECIFICATION.md#10-circuit-statement). D denotes the Euclidean equation and remainder bound of [§8](SPECIFICATION.md#8-auxiliary-variables).

**Satisfiability.** The sample price 10050 at reference 10000, 100 basis points and tick 5 returns unit. [Case analysis](../proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis)

### Soundness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| P1.1 | **Basis point limit**<br>$`R\Rightarrow a\le10000`$ | Basis points (P_1) | main | verified | [Case analysis](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) |
| P2.1 | **Exact division**<br>$`R\Rightarrow D`$ | Band and division (P_2) | main | verified | [Case analysis](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis) |
| P2.2 | The lower price check admits equality at the exact distance limit.<br>**Strict lower distance**<br>$`R\Rightarrow 10000r\lt10000v+ra`$ | Band and division (P_2) | main | disproven | [Case analysis](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |
| P2.3 | **Strict upper distance**<br>$`R\Rightarrow 10000v\lt10000r+ra`$ | Band and division (P_2) | main | verified | [Case analysis](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) |
| P3.1 | The entry omits the positive tick check and accepts zero tick at zero price.<br>**Positive tick**<br>$`R\Rightarrow 0\lt k`$ | Tick grid (P_3) | main | disproven | [Case analysis](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) |
| P3.2 | **Grid index**<br>$`R\Rightarrow v=sk`$ | Tick grid (P_3) | main | verified | [Case analysis](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.1 | The entry omits the positive tick check and accepts zero tick at zero price.<br>**All price requirements**<br>$`R\Rightarrow S`$ | Basis points (P_1), Band and division (P_2), Tick grid (P_3) | main | disproven | [Case analysis](../proofs/property_7/TRUSTBOUNDARY.md#case-analysis) |

### Completeness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| Q1.1 | **Basis point guard**<br>$`S\Rightarrow a\le10000`$ | Basis points (Q_1) | main | verified | [Case analysis](../proofs/property_8/TRUSTBOUNDARY.md#case-analysis) |
| Q2.1 | **Division and lower guards**<br>$`S\Rightarrow D\land d\le r\land r-d\le v`$ | Band and division (Q_2) | main | verified | [Case analysis](../proofs/property_9/TRUSTBOUNDARY.md#case-analysis) |
| Q2.2 | The strict upper check after rounding down can exclude an interior price.<br>**Upper guard**<br>$`S\Rightarrow v\lt r+d`$ | Band and division (Q_2) | main | disproven | [Case analysis](../proofs/property_10/TRUSTBOUNDARY.md#case-analysis) |
| Q3.1 | **Tick product**<br>$`S\Rightarrow v=sk`$ | Tick grid (Q_3) | main | verified | [Case analysis](../proofs/property_11/TRUSTBOUNDARY.md#case-analysis) |
| Q-shared.1 | The strict upper check after rounding down can exclude an interior price.<br>**Accept every valid order**<br>$`S\Rightarrow R`$ | Basis points (Q_1), Band and division (Q_2), Tick grid (Q_3) | main | disproven | [Case analysis](../proofs/property_12/TRUSTBOUNDARY.md#case-analysis) |
