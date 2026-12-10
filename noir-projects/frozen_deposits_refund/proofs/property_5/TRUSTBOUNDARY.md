# P5.1 · Batch representation

[Proposition index](../../specification/PROPOSITIONS.md) · [Specification](../../specification/SPECIFICATION.md#p-5)

## Claim

Active items are a nonempty prefix of positive amounts. Every remaining private slot is the SDK padding record and emits zero.

## Checked declaration

- [zero_padding_outputs](theorem_5.lean#L17)
- [sparse_profile](theorem_5.lean#L29)
- [sparse_batch_accepted](theorem_5.lean#L37)

## Case analysis

Every original slot with amount zero has public return zero at the same slot. The shipped program nevertheless accepts a zero-amount first slot followed by a ten-unit second slot with a nonzero public return. This kernel-checked assignment refutes the required nonempty positive-prefix layout. The current portal blocks this exact sparse public vector by accepting only a nonempty compact list of nonzero nullifiers and right-padding it with zeros before proof verification. D8 · [Refund inputs](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/docs/sdk/refunds.md#L24-L58)

## Counterexample and exploitability

[SparseCounterexample](SparseCounterexample.lean) is a kernel-checked accepted lower-side assignment to the shipped bytes. Slot 0 has amount and return zero. Slot 1 has amount 10 and a nonzero return. A caller that bypasses or changes the SDK can therefore produce a valid proof for a noncanonical sparse batch when interacting with the raw verifier. Arbitrary private fields in a zero-amount slot are also not required to equal the SDK padding record.

The current `OxidePortal` does not expose that sparse public-input shape. It rejects an empty nullifier list and every zero nullifier, writes the caller list contiguously from the first return position, right-pads the remainder with zeros, and verifies the proof against that rebuilt vector. The registered TEE signer independently derives a compact nullifier list and signs the same public inputs. Therefore the checked sparse proof cannot finalize through the pinned portal even with a malicious SDK. This is an integration-dependent defense. A direct verifier integration, a portal change that admits holes, or a compromised registered signer would expose the circuit weakness. [Portal construction](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/l1-contracts/src/core/OxidePortal.sol#L256-L297) · [TEE construction](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/yarn-project/tee-enclave/src/signer.ts#L732-L819)

**Exploitability verdict.** A malicious SDK alone cannot exploit this against the pinned portal. The current-deployment impact is informational witness malleability. The defect becomes potentially high impact if another integration pays from the raw verifier result without independently enforcing a compact nonzero return prefix.

## Circuit trust boundary

The portal supplies the deployment context and frozen checkpoint, verifies the proof, and enforces the applicable nullifier and transfer rules. This agent review covers the circuit. Enforcement in the deployed portal and prover backend remains an external obligation. [Caller requirements](../../specification/SPECIFICATION.md#12-external-verification-requirements) · [Extraction](../../transpile_acir_lean/TRUSTBOUNDARY.md)

<details>
<summary>Compiler assumptions</summary>

Applying the pinned ACIR model to the shipped RC3 artifact assumes agreement on the used opcodes and ABI. The requester approved retaining this open assumption. [Build record](../../../../build-parameters.json)

</details>

<details>
<summary>Lean standard assumptions</summary>

- `zero_padding_outputs` uses `propext`, `Quot.sound`.
- `sparse_profile` uses `propext`.
- `sparse_batch_accepted` uses `propext`, `Quot.sound`.

</details>
