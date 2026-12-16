# Trust boundary for withdraw P2.1 · Identity commitment

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#p-2)

## Claim

For every upper-accepted ABI pair, the returned identity commitment is the unary Poseidon hash of the supplied secret, independent of the address.

$`R^{\mathrm{upper}}(x,w)\Rightarrow c=H_1(s)`$

## Checked declaration

Pending. No checked theorem is available for this claim.

## Case analysis

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| The returned identity commitment is the unary Poseidon hash of the supplied secret, independent of the address. | proof open | none | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/withdraw/src/main.nr#L3-L8) · [Poseidon](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L40) | not needed |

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
