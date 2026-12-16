# Trust boundary for signal Q2.1 · Commitments and Merkle root

[Proposition index](../../specification/PROPOSITIONS.md#proposition-index) · [Circuit specification](../../specification/SPECIFICATION.md#q-2)

## Claim

For every specification-valid ABI pair, construct a lower-accepted extension. Realize the identity and rate hashes and the entire ordered path, returning the specified root.

$`S(x,w)\Rightarrow\exists t,\ \mathrm{Run}^{\mathrm{lower}}(x,w,t)\land Q_2(x,w,t)`$<br>$`t_{38}=r=r_{16}\text{ with the rate leaf and all path hashes.}`$

## Checked declaration

Pending. No checked theorem is available for this claim.

## Case analysis

| Part of the claim | State | Lean result | Circuit code | Enforced outside the circuit |
| --- | --- | --- | --- | --- |
| Realize the identity and rate hashes and the entire ordered path, returning the specified root. | proof open | none | [main](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/main.nr#L15-L42) · [compute_merkle_root](https://github.com/jilgolfo/rln.nr-jilgolfo/blob/f48fc4455a643ec4772fa8e41ae99582e41110cb/crates/signal/src/utils.nr#L5-L17) · [Poseidon](https://github.com/noir-lang/poseidon/blob/e105cdd5c79c222860d53c5dfdb8fa8012b291c0/src/poseidon/bn254.nr#L13-L40) | not needed |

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
