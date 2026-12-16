# Trust boundary for withdraw Q1.1 · Recipient encoding

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#q-1)

## Claim

For every specification-valid ABI pair, construct a lower-accepted extension. Carry the recipient unchanged into the first public slot of an accepted extension.

$`S(x,w)\Rightarrow\exists t,\ \mathrm{Run}^{\mathrm{lower}}(x,w,t)\land Q_1(x,w,t)`$<br>$`t_1=a`$

## Checked declaration

Pending. No checked theorem is available for this claim.

## Case analysis

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| Carry the recipient unchanged into the first public slot of an accepted extension. | proof open | none | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) | not needed |

The next step is to check the stated implication against the [certified entry](../../transpile_acir_lean/ABI.lean) and the [reference](https://github.com/Rate-Limiting-Nullifier/rln-docs/blob/60f94e5e068073fac8c7e9b803680f34f737012a/src/formal_spec.md).

## Circuit trust boundary

The goal concerns the circuit alone. The [integration requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) apply only to downstream use.

<details>
<summary>Compiler assumptions</summary>

See [extraction assumptions](../../transpile_acir_lean/TRUSTBOUNDARY.md). Additional dependencies await a checked theorem.

</details>

<details>
<summary>Lean standard assumptions</summary>

Kernel dependencies await a checked theorem.

</details>
