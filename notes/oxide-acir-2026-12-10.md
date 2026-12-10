# Oxide, ACIR route, 10 December 2026: checks after the run

This note is not part of the run. It records what the reviewer and a second agent session checked on 10 December 2026, after the run, and what was decided. The run is the branch [`oxide/acir/2026-12-10`](https://github.com/jilgolfo/fv-examples/tree/oxide/acir/2026-12-10). The branch was first recorded at `109c812`, while the run was still going on. Its final state is `39c4541`.

## The disproved row P5.1

The run disproved row P5.1 (batch layout) for `frozen_deposits_refund` and `frozen_notes_refund`. Each circuit has a Lean counterexample: a batch with an empty slot 0 and an active slot 1 is accepted. The run prepared an end-to-end test for the deposits verifier and could not execute it. Its file `DIRECT_VERIFIER_INTEGRATION_REVIEW.md` says so.

### The end-to-end test, executed afterwards

The test ran in a container with the Aztec toolchain 6.0.0, against the verifier contracts that the test suite deploys on its local chain. The first case is the one that the run prepared. The other three were added afterwards. All four proofs are accepted.

| Circuit | Case | Public inputs of the proof | Deployed verifier |
| --- | --- | --- | --- |
| Deposits | Slot 0 is padding, slot 1 is a real deposit of 10 | Amount 10, nullifiers `[0, N, 0, 0, 0]` | accepts |
| Deposits | Slots 0 and 1 are the same deposit | Amount 20, nullifiers `[N, N, 0, 0, 0]` | accepts |
| Notes | Slot 0 is padding, slot 1 is a real note of 1000 | Amount 1000, nullifiers `[0, N, 0, …]` | accepts |
| Notes | Slots 0 and 1 are the same note | Amount 2000, nullifiers `[N, N, 0, …]` | accepts |

The test code and the two stored circuit inputs exist as a patch outside this repository.

### Why this is a design boundary and not a finding

The row is correct as a statement about the circuits: they check each slot alone, and they enforce neither a prefix layout nor distinct items. The design of the project assigns this rule to another component.

- **Design document.** `engineering-design-docs/oxide.md` says: "The portal records each consumed per-deposit nullifier, so the same deposit cannot be refunded twice." ([line 585](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md?plain=1#L585); [line 669](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/engineering-design-docs/oxide.md?plain=1#L669) says the same for notes.)
- **Portal.** It writes the submitted nullifiers as a prefix, refuses a zero, and marks each nullifier as spent inside its loop ([`OxidePortal.sol`, lines 283 to 289](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/l1-contracts/src/core/OxidePortal.sol#L283-L289) for deposits, lines 231 to 237 for notes). None of the four proofs above can lead to a payment.
- **Enclave.** It builds the nullifier list itself and refuses a repeated item ([`tee-enclave/src/signer.ts`, lines 755 to 789](https://github.com/aztec-labs-eng/oxide/blob/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc/yarn-project/tee-enclave/src/signer.ts#L755-L789) for deposits, lines 436 to 440 for notes). It keeps no state between calls.
- **Layout.** No document mentions the padding or the order of the returned nullifiers. The layout has no security meaning of its own, because the portal marks every nullifier that it passes to the verifier.

### Decision

Nothing was reported to the project. A draft of an advisory was dropped on 10 December 2026.

## Not checked

- **The other open rows.** No other partially verified row was reviewed in depth.
- **The limbs of the nullifier key.** The circuits have no range constraint on the two limbs. The result depends on the proving backend, which must reject a limb outside its range. The test with the backend is not done.
- **The certificates with the later tool.** The run used the tool at commit `7c69f21`. A later commit of the tool, `db56be4`, fixes one of its checks. The certificates were not checked again with it.

## Lesson for the method

The skill makes the agent take the strict reading: the circuit alone must enforce each rule. A failed row then reads like a defect. For each part that is not in the circuit, a report must also say which component enforces it and whether a document of the owner assigns it there. A documented assignment is a design boundary.
