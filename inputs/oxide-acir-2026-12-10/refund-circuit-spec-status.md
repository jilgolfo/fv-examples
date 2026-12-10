# Specification sources for the refund circuits

This document is not a specification. It names, for each refund circuit, the sources that specify the circuit, and the points that those sources leave open.

To get a specification of a circuit:

1. Take each requirement from the sources that this document names for the circuit.
2. Read the circuit code for the representation only: names, types, layouts, constants and the order of the inputs. Do not take a requirement from the circuit code. A requirement says which check the circuit must make, on which operand, and which inputs it must reject or accept.
3. A point that the sources leave open is a gap. Decide each gap in favor of the attack, as the specification stage of the skill requires. Record the decision in the file `specification/SPEC_DECISIONS.md` of the circuit. Never decide a gap by what the circuit does.

All paths are relative to the root of `aztec-labs-eng/oxide` at revision `71a9b78c6e3f76a0cf3033ea104d07c59abf01bc`.

## Status of the sources

- The public documentation calls the design document "the full specification" ([`docs/guide/how-it-works.md`](docs/guide/how-it-works.md), first paragraph).
- [`AGENTS.md`](AGENTS.md) says: "The code is authoritative. When a design document conflicts with the code, follow the code and report the mismatch." This rule is for work on the implementation. It shows that a design document can be older than the code. It does not make the circuit code a source of requirements. In this verification the code is the object that is checked: keep the requirement of the source, and report a conflict with the code as a result.
- On 9 December 2026 the branch `main` holds no circuit-level specification, no audit report and no formal verification.
- Two other public branches hold older material that concerns the refunds: a threat model and a formal model. See [Sources on other branches](#sources-on-other-branches). Where such a source differs from a source on `main`, the source on `main` is the newer one.
- Two more branches (`origin/claude/oxide-tee-security-audit-o5dqzk` and `origin/claude/oxide-tee-security-audit-um28ut`, August and September 2026) hold reports of a security review of the enclave boundary. They are not sources for the circuits.

## Circuits

| Circuit | Entry point | Portal function that checks the proof |
| --- | --- | --- |
| Unprocessed deposit refund | `noir-projects/unprocessed_deposit_refund/src/main.nr` | `refundUnprocessedDeposit` |
| Frozen deposits refund | `noir-projects/frozen_deposits_refund/src/main.nr` | `refundFrozenDeposits` |
| Frozen notes refund | `noir-projects/frozen_notes_refund/src/main.nr` | `refundFrozenNotes` |

## Sources for all three circuits

| Source | Content |
| --- | --- |
| [`engineering-design-docs/oxide.md`](engineering-design-docs/oxide.md#forced-rollup-migration), section "Forced Rollup Migration" | The freeze and the frozen archive. |
| [`engineering-design-docs/oxide.md`](engineering-design-docs/oxide.md#recovering-stuck-funds), section "Recovering stuck funds" | The three refund paths. |
| [`engineering-design-docs/oxide.md`](engineering-design-docs/oxide.md#migration-signature), section "Migration signature" | The authorization of a refund by the owner of the funds, the two signing modes, and `refundCommitment`. |
| [`engineering-design-docs/oxide.md`](engineering-design-docs/oxide.md#tee-signature-verification-on-l1), section "TEE signature verification on L1" | The enclave signature that the portal checks next to the proof. |
| [`engineering-design-docs/oxide.md`](engineering-design-docs/oxide.md#deposit), section "Deposit" | The recipient commitment, the deposit message and the deposit record of the portal. |
| [`engineering-design-docs/withdraw_and_execute.md`](engineering-design-docs/withdraw_and_execute.md) | The executor and the user payload. |
| [`engineering-design-docs/trust_model.md`](engineering-design-docs/trust_model.md), section "Recovery" | The guarantees and the trust assumptions of recovery. |
| [`engineering-design-docs/TERMINOLOGY.md`](engineering-design-docs/TERMINOLOGY.md) | The terms exit, refund and withdrawal. |
| [`docs/portal/freeze.md`](docs/portal/freeze.md) | The recovery paths, with one sentence on what each proof shows. |
| [`docs/reference/constants.md`](docs/reference/constants.md) | The limits, the signature domains and some hash formulas. |
| [`docs/contracts/l1.md`](docs/contracts/l1.md) | The interface of the portal. |
| [`docs/sdk/refunds.md`](docs/sdk/refunds.md) | The data that a user gives to build each refund. |
| The tests in the `main.nr` of each entry point, in [`noir-projects/refund_lib/src/`](noir-projects/refund_lib/src/) and in [`noir-projects/oxide_lib/src/webauthn.nr`](noir-projects/oxide_lib/src/webauthn.nr) | Inputs that a circuit or a helper must accept, and inputs that it must reject. The name of each test states the intent. Only the tests are a source. The functions that they test are not. |
| [`l1-contracts/src/core/OxidePortal.sol`](l1-contracts/src/core/OxidePortal.sol), the three refund functions | The caller of each verifier. It builds the public inputs of each proof. |
| `OxidePortal.refundUnprocessedDeposit.t.sol`, `OxidePortal.refundFrozenDeposits.t.sol` and `OxidePortal.refundFrozenNotes.t.sol` in [`l1-contracts/test/core/`](l1-contracts/test/core/) | The tests of these three functions. |
| `unprocessed_deposit.ts`, `frozen_deposits.ts`, `frozen_notes.ts` and `sign_migration.ts` in [`yarn-project/oxide-client/src/`](yarn-project/oxide-client/src/) | The client code that builds each refund proof and signs the migration. |

## Sources on other branches

These files are not on `main`. Read a file with `git show <branch>:<path>`.

| Branch and date of its last commit | File | Content | Limits |
| --- | --- | --- | --- |
| `origin/is/threat_model`, 23 July 2026 | `engineering-design-docs/threat-model.md`, sections "Key protocol invariants" and "10. Freeze and recovery" | The invariants INV-1 to INV-6. One threat table for each refund flow (UD-1 to UD-6, FD-1 to FD-5, FN-1 to FN-7). Each row names an attack and the check that stops it. | It describes an earlier design of the authorization: the owner signs the message hash or the note hash with `l1Recipient` and `processorTip`. On `main` the owner signs `executor` and `userPayloadHash`. |
| `origin/mitch/formal-spec`, 1 May 2026 | `formal/Oxide/*.lean`, `formal/README.md`, `formal/TODO.md`, `DESIGN.md` | A Lean 4 model of the bridge with the theorems `bridge_solvency`, `releases_pairwise_disjoint_inputs` and `authentication`. The axiom `forced_exit_verifier_sound` in `formal/Oxide/PerPathLemmas.lean` states what the forced-exit circuit must guarantee. | It describes an earlier design with one forced-exit circuit and the public inputs `(archive_root, amount, recipient, nullifiers)`. The README says that this circuit did not exist then. |
| `origin/mitch/formal-spec`, 1 May 2026 | `specs/01-protocol-overview.md` to `specs/19-governance.md` | A specification of the Aztec protocol. It includes `02-constants.md`, `03-cryptographic-primitives.md`, `04-state-model.md`, `11-cross-chain-messaging.md` and `13-addresses-and-keys.md`. | It does not describe the refund circuits. Its Aztec version can differ from the tag `v6.0.0` that the circuits use. |

## Sources and gaps for each circuit

Each list names points that the sources leave open. The lists are not complete: a requirement that only the circuit code supports is a gap too. Some points concern the representation only, and the code settles them. Every other point needs a decision.

### Unprocessed deposit refund

**Source:** [`engineering-design-docs/oxide.md`](engineering-design-docs/oxide.md#1-unprocessed-deposit-refund), section "1. Unprocessed Deposit Refund". It gives three numbered checks, the set of public inputs and a derivation diagram.

**Older source:** the threat model, section "Refund flow 1 — Unprocessed deposit", with the threats UD-1 to UD-6.

**Gaps:**

- The types and the ranges of the two leaf indexes in the non-absorption check.
- How the circuit identifies the frozen tip in the frozen archive.
- The role of `l2Token`, which is not in the set of public inputs.

### Frozen deposits refund

**Source:** [`engineering-design-docs/oxide.md`](engineering-design-docs/oxide.md#2-frozen-deposits-refund), section "2. Frozen Deposits Refund". It gives four numbered checks, three rules for the deposits of one refund, the set of public inputs and a derivation diagram.

**Older source:** the threat model, section "Refund flow 2 — Frozen deposit", with the threats FD-1 to FD-5.

**Gaps:**

- The slots that a refund of fewer than five deposits does not use: how the inputs represent them, which checks apply to them, and what the circuit returns for them.
- How the circuit shows that a nullifier is absent from the nullifier tree.
- Whether two slots of one proof can hold the same deposit.
- The order of the returned nullifiers.
- How the circuit identifies the frozen tip in the frozen archive.
- The role of `l2Token`, which is not in the set of public inputs.

### Frozen notes refund

**Source:** [`engineering-design-docs/oxide.md`](engineering-design-docs/oxide.md#3-frozen-notes-refund), section "3. Frozen Notes Refund". It gives four numbered checks, the set of public inputs, the note hash formula and a derivation diagram.

**Older sources:** the threat model, section "Refund flow 3 — Frozen notes", with the threats FN-1 to FN-7. The axiom `forced_exit_verifier_sound` of the formal model, for the forced-exit circuit that came before this circuit.

**Gaps:**

- The slots that a refund of fewer than twenty notes does not use: how the inputs represent them, which checks apply to them, and what the circuit returns for them.
- How the circuit shows that a nullifier is absent from the nullifier tree.
- Whether two slots of one proof can hold the same note.
- The order of the returned nullifiers.
- The storage slot in the note hash formula.
- How `l1Portal` enters the checks of this circuit.
- How the circuit identifies the frozen tip in the frozen archive.

## Gaps that all three circuits share

- The order, the types and the encoding of the public inputs and of the returned values.
- The private inputs: their names, types and meaning.
- The conditions that `executor` must satisfy.
- Integer widths other than "amounts are `u128`", and the behavior of a sum at its limit.
- The hash function `H` in `refundCommitment = H(executor, userPayloadHash)`.
- The hash functions, domain separators and encodings behind each derivation diagram.
- The Aztec primitives: address derivation, key derivation, siloing, note hash, nullifier, tree membership, block header and archive.
- The checks of a WebAuthn assertion in passkey mode, and the checks of the signature in fallback-key mode.
- The split of a check between the circuit, the enclave and the portal, where a source names more than one of them for the same check.
- Completeness: which inputs the circuit must accept.

## Code that gives the representation

Read this code for names, types, layouts, constants and the order of the inputs. It does not fill a gap.

| Topic | Code |
| --- | --- |
| Public inputs, private inputs and returned values | The function `main` of each entry point. `l1-contracts/src/core/OxidePortal.sol` builds the public inputs for each verifier in the three refund functions. |
| Frozen tip | `noir-projects/refund_lib/src/frozen_tip.nr` |
| Migration signature | `noir-projects/refund_lib/src/migration_signature.nr`, `noir-projects/oxide_lib/src/webauthn.nr`, `noir-projects/oxide_lib/src/account_address.nr` |
| Recipient commitment and deposit message | `noir-projects/oxide_lib/src/recipient_commitment.nr`, `noir-projects/oxide_token_lib/src/deposit_message_hashing.nr`, `noir-projects/oxide_token_lib/src/content_hash.nr` |
| Note hash | `noir-projects/oxide_token_lib/src/note.nr` |
| Constants | `noir-projects/oxide_lib/src/constants.nr` |
| Aztec primitives | The dependency `aztec`: `noir-projects/aztec-nr/aztec` of `aztec-labs-eng/aztec-node` at tag `v6.0.0`. |
