# Trust boundary for withdraw P-shared.1 · Public recipient and address independence

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#combined)

## Claim

For every upper-accepted pair, any replacement field address admits a lower-accepted assignment with the same secret and commitment. This is a new public instance.

$`R^{\mathrm{upper}}((a,c),s)\Rightarrow\forall a^\prime\in F,\ R^{\mathrm{lower}}((a^\prime,c),s)`$

## Checked declaration

Pending. No checked theorem is available for this claim.

## Case analysis

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| Check that changing the field address preserves satisfiability for the same secret and commitment. | proof open | none | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) | not needed |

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
