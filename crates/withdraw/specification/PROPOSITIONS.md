# Propositions for withdraw

## Proposition index

For `withdraw::main` in the patched Noir 1.0.0 build (`v001`), every row quantifies over the complete public vector $`x`$ and the supplied private vector $`w`$. Soundness starts from upper acceptance. Completeness fixes the same input and output values, assumes the ideal predicate $`S`$, and constructs a lower execution on one assignment $`t`$. The 160-bit bound is the agent’s D2 modeling assumption. The public recipient is a full field element at the ABI.

**Satisfiability.** Secret 42 and recipient 1234 admit a lower execution returning the unary commitment. This separate check is outside both row counts. [Case analysis](../proofs/satisfiability/TRUSTBOUNDARY.md#case-analysis)

### Soundness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| P1.1 | For every upper-accepted ABI pair, the original public recipient is a canonical 160-bit address under decision D2.<br>$`R^{\mathrm{upper}}(x,w)\Rightarrow [a]\lt 2^{160}`$<br>The canonical bound comes from D2. The public-field guarantee holds. | Recipient encoding (P_1) | `main` | disproven | [Case analysis](../proofs/property_1/TRUSTBOUNDARY.md#case-analysis) |
| P2.1 | For every upper-accepted ABI pair, the returned identity commitment is the unary Poseidon hash of the supplied secret, independent of the address.<br>$`R^{\mathrm{upper}}(x,w)\Rightarrow c=H_1(s)`$ | Identity commitment (P_2) | `main` and `hash_1` | verified | [Case analysis](../proofs/property_2/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.1 | For every upper-accepted pair, any replacement field address admits a lower-accepted assignment with the same secret and commitment. This is a new public instance.<br>$`R^{\mathrm{upper}}((a,c),s)\Rightarrow\forall a^\prime\in F,\ R^{\mathrm{lower}}((a^\prime,c),s)`$ | Recipient encoding (P_1)<br>Identity commitment (P_2) | `main` | verified | [Case analysis](../proofs/property_3/TRUSTBOUNDARY.md#case-analysis) |
| P-shared.2 | Every upper-accepted pair meets the entire ideal relation on the same public and private values.<br>$`R^{\mathrm{upper}}(x,w)\Rightarrow S(x,w)`$<br>The canonical bound comes from D2. The public-field guarantee holds. | Recipient encoding (P_1)<br>Identity commitment (P_2) | `main` | disproven | [Case analysis](../proofs/property_4/TRUSTBOUNDARY.md#case-analysis) |

### Completeness propositions

| No. | Proposition | Specification | Subcircuit | Status | Trust boundary |
| ---: | --- | --- | --- | --- | --- |
| Q1.1 | For every specification-valid ABI pair, construct a lower-accepted extension. Carry the recipient unchanged into the first public slot of an accepted extension.<br>$`S(x,w)\Rightarrow\exists t,\ \mathrm{Run}^{\mathrm{lower}}(x,w,t)\land Q_1(x,w,t)`$<br>$`t_1=a`$ | Recipient encoding (Q_1) | `main` | verified | [Case analysis](../proofs/property_5/TRUSTBOUNDARY.md#case-analysis) |
| Q2.1 | For every specification-valid ABI pair, construct a lower-accepted extension. Execute the unary hash on the secret and return the specified commitment for any permitted address.<br>$`S(x,w)\Rightarrow\exists t,\ \mathrm{Run}^{\mathrm{lower}}(x,w,t)\land Q_2(x,w,t)`$<br>$`t_0=s,\ t_2=c=H_1(s)`$ | Identity commitment (Q_2) | `main` and `hash_1` | verified | [Case analysis](../proofs/property_6/TRUSTBOUNDARY.md#case-analysis) |
| Q-shared.1 | Every specification-valid pair has one compatible lower-side execution meeting every local obligation and returning the specified outputs.<br>$`S(x,w)\Rightarrow R^{\mathrm{lower}}(x,w)`$ | Recipient encoding (Q_1)<br>Identity commitment (Q_2) | `main` | verified | [Case analysis](../proofs/property_7/TRUSTBOUNDARY.md#case-analysis) |
