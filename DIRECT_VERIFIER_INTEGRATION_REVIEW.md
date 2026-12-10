# Direct verifier integration review

## Finding

The shipped `frozen_deposits_refund` and `frozen_notes_refund` programs accept a sparse batch in which slot 0 has amount and return zero while slot 1 has a positive amount and nonzero return. This refutes the specified nonempty active-prefix layout. [Frozen deposits counterexample](noir-projects/frozen_deposits_refund/proofs/property_5/TRUSTBOUNDARY.md#counterexample-and-exploitability) · [Frozen notes counterexample](noir-projects/frozen_notes_refund/proofs/property_5/TRUSTBOUNDARY.md#counterexample-and-exploitability)

The generated verifier contracts are public, stateless proof checkers. A valid sparse proof therefore returns `true` when an integration supplies its sparse public-input vector directly. Verification alone does not move funds. The consequence depends on what the caller does after accepting that result. An integration that pays the public amount without independently requiring a compact nonzero returned-nullifier prefix could treat the noncanonical proof as an authorized refund.

## Conditional replay exploit

A vulnerable direct consumer commonly has the following shape: verify the proof, scan returned nullifiers until the first zero padding value, mark the scanned nullifiers as spent and pay the public refund amount. With the accepted sparse vector `[0, N, 0, ...]`, such a consumer stops at slot 0 and records no nullifier even though the proof's public amount includes the active item in slot 1. It can then pay the amount and accept the same proof again, or leave the underlying item available to another refund path.

The E2E PoC establishes the cryptographic prerequisite: a real proof with that sparse public vector is accepted by the deployed raw verifier. A payout or replay PoC requires a concrete consumer with the vulnerable post-verification logic; no such production consumer exists in the pinned repository. A safe consumer must reject an empty first return, reject every hole before a later nonzero return, reject duplicate or previously consumed returns, atomically consume all active returns before value transfer, and bind the amount, executor and domain fields used for payment to the verified public vector.

## Pinned repository call graph

The pinned Oxide production code has one consumer of each batch verifier. `OxidePortal.refundFrozenNotes` and `OxidePortal.refundFrozenDeposits` rebuild the full public vector and then call the corresponding verifier. No other production contract or TypeScript service in the pinned repository consumes a successful verifier result to authorize value transfer. [Notes verifier call](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/l1-contracts/src/core/OxidePortal.sol#L203-L249) · [Deposits verifier call](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/l1-contracts/src/core/OxidePortal.sol#L256-L300)

The repository also has a test-only helper that calls deployed verifier contracts directly. It does not authorize a payment or update protocol state. [Direct-verifier test helper](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/yarn-project/end-to-end/src/test_utils/portal/proof_validation.ts#L36-L51)

## Current portal defense

The portal does not trust the SDK's padding layout. It independently enforces all of the conditions that block the checked sparse proof.

- The caller must submit at least one returned nullifier and no more than the circuit capacity.
- Every submitted nullifier must be nonzero.
- Submitted nullifiers are written contiguously from the first return position. The fixed-size memory array leaves only a zero suffix.
- A registered TEE signature covers that reconstructed public vector.
- The proof is verified against the same reconstructed vector before payment.

Submitting `[0, N]` reverts at the zero-nullifier check. Submitting `[N]` constructs `[N, 0, ...]`, which does not match the checked sparse proof's `[0, N, 0, ...]`. The pinned TEE signer independently derives a compact list from validated items rather than accepting an SDK-supplied sparse array. [Notes portal construction](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/l1-contracts/src/core/OxidePortal.sol#L210-L246) · [Deposits portal construction](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/l1-contracts/src/core/OxidePortal.sol#L263-L297) · [Notes TEE construction](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/yarn-project/tee-enclave/src/signer.ts#L670-L729) · [Deposits TEE construction](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/yarn-project/tee-enclave/src/signer.ts#L732-L819)

## Verdict

| Scope | Exploitability | Impact |
| --- | --- | --- |
| Shipped circuit through a raw verifier consumer | Exploitable if the consumer treats `true` as sufficient authorization | Potentially high, depending on the consumer's payment or state transition |
| Pinned `OxidePortal` with a malicious SDK | The checked sparse construction is blocked | No payout impact from this construction |
| Arbitrary private fields in zero-amount padding slots | Accepted by the circuit | Informational witness malleability under the pinned portal |

The portal checks are therefore a security-critical integration obligation rather than redundant validation. Future integrations must preserve the compact nonzero prefix, fixed zero suffix, public-vector binding, replay protection, and payout ordering.

## Evidence needed for deployment-level closure

The repository review is complete for the pinned source. A deployment-level review additionally needs the following material.

- The chain and deployed portal, factory, verifier, and TEE-registry addresses.
- Deployment receipts or verified bytecode showing that each portal points to the intended verifier.
- Any off-repository contract, relayer, bridge, indexer, or backend that calls a refund verifier directly or consumes its result.
- Any proxy, upgrade, wrapper, or alternate portal implementation around the pinned contracts.
- The production TEE admission policy and confirmation that registered signers run the compact-list construction reviewed above.

An RPC endpoint is useful but not required if verified deployment bytecode and receipts are available.

## E2E regression PoC

An E2E regression test was prepared in the Oxide checkout at `yarn-project/end-to-end/src/e2e_proof_validation/refund_proofs.test.ts`. It loads the checked malicious Noir input, bypasses the SDK's typed canonical-padding builder, generates a real UltraHonk proof, asserts the sparse public return vector and calls the deployed `FrozenDepositsRefundVerifier` directly. The fixture decodes to SHA-256 `64e1caffa580e1e2d90b304d7890d71b7a8dd41b2e6fe1e7470d3b4dee6ea0b2`, matching the input used for the Lean counterexample.

The PoC was not executed on the review host. At finalization, that host lacked all of the following prerequisites:

- Node.js 24.22.1, Corepack and the repository-pinned Yarn 4.5.2.
- GNU Parallel and `jq`; GNU tar and `zstd` were present.
- The Aztec 6.0.0 toolchain commands `aztec`, `aztec-nargo`, `aztec-bb`, `aztec-forge` and `aztec-anvil`.
- The root and `yarn-project` dependency trees (`node_modules`).
- The generated Noir, verifier, ABI, contract-binding and TypeScript build outputs produced by the repository bootstrap.

No production addresses, RPC credentials or live deployment are required for this test. The E2E fixture starts its own local L1 and in-process Aztec environment, deploys the matching verifier, generates the proof and calls that verifier directly.

After installing the system and Aztec prerequisites documented by the pinned Oxide checkout, reproduce the missing execution from the Oxide repository root with:

```sh
./bootstrap.sh
cd yarn-project
LOG_LEVEL=warn yarn workspace @oxide/end-to-end run test:e2e \
  e2e_proof_validation/refund_proofs
```

The repository CI assigns this shard a 28-minute job timeout. The test itself uses a 20-minute timeout because local chain setup, circuit execution and UltraHonk proving are substantial. A successful run must reach the added sparse-batch case, generate the proof, observe returns `[0, N, 0, ...]`, receive `true` from the deployed direct verifier and satisfy the final assertion. The formal ACIR execution, imported Lean assignment and kernel-checked acceptance passed independently; they do not substitute for this unexecuted EVM-verifier check. [Lean counterexample](noir-projects/frozen_deposits_refund/proofs/property_5/SparseCounterexample.lean)
