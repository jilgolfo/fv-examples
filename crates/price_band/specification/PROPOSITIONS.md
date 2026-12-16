# Propositions for price_band

## Proposition index

For `main` in v001, every row quantifies over all typed public x and private w in ABI order. R means a successful unit return and S means all intended clauses hold. The symbols and predicate numbers follow [§10 of the specification](SPECIFICATION.md#10-circuit-statement).

**Satisfiability.** Lean proved one successful assignment independently of the directional totals. [Case analysis](../proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis)

### Soundness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| P1.1 | **Rate limit**<br>$`R(x,w)\Rightarrow b\le B`$ | Rate limit (P_1) | `main` | verified | [Case analysis](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) |
| P2.1 | **Canonical division**<br>$`R(x,w)\Rightarrow d\lt B\land rb=mB+d`$ | Band and helpers (P_2) | `main` | verified | [Case analysis](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis) |
| P2.2 | **Strict lower edge**<br>$`R(x,w)\Rightarrow r\lt a+m`$ | Band and helpers (P_2) | `main` | disproven | [Case analysis](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |
| P2.3 | **Strict upper edge**<br>$`R(x,w)\Rightarrow a\lt r+m`$ | Band and helpers (P_2) | `main` | verified | [Case analysis](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) |
| P3.1 | **Positive tick**<br>$`R(x,w)\Rightarrow 0\lt h`$ | Tick grid (P_3) | `main` | disproven | [Case analysis](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) |
| P3.2 | **Tick count and divisibility**<br>$`R(x,w)\Rightarrow a=sh`$ | Tick grid (P_3) | `main` | verified | [Case analysis](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.1 | **Full soundness**<br>$`R(x,w)\Rightarrow S(x,w)`$ | Rate limit (P_1) · Band and helpers (P_2) · Tick grid (P_3) | `main` | disproven | [Case analysis](../proofs/property_7/TRUSTBOUNDARY.md#case-analysis) |

### Completeness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| Q1.1 | **Pass rate check**<br>$`S(x,w)\Rightarrow b\le B`$ | Rate limit (Q_1) | `main` | verified | [Case analysis](../proofs/property_8/TRUSTBOUNDARY.md#case-analysis) |
| Q2.1 | **Realize division**<br>$`S(x,w)\Rightarrow d\lt B\land rb=mB+d`$ | Band and helpers (Q_2) | `main` | verified | [Case analysis](../proofs/property_9/TRUSTBOUNDARY.md#case-analysis) |
| Q2.2 | **Safe band comparisons**<br>$`S(x,w)\Rightarrow m\le r\land r\le a+m\land a\lt r+m`$ | Band and helpers (Q_2) | `main` | verified | [Case analysis](../proofs/property_10/TRUSTBOUNDARY.md#case-analysis) |
| Q3.1 | **Realize tick product**<br>$`S(x,w)\Rightarrow a=sh`$ | Tick grid (Q_3) | `main` | verified | [Case analysis](../proofs/property_11/TRUSTBOUNDARY.md#case-analysis) |
| Q-shared.1 | **Full completeness**<br>$`S(x,w)\Rightarrow R(x,w)`$ | Rate limit (Q_1) · Band and helpers (Q_2) · Tick grid (Q_3) | `main` | verified | [Case analysis](../proofs/property_12/TRUSTBOUNDARY.md#case-analysis) |
