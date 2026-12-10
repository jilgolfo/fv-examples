# Checking the Lean proofs

## Source and scope

The entries `noir-projects/unprocessed_deposit_refund/src/main.nr`, `noir-projects/frozen_deposits_refund/src/main.nr`, `noir-projects/frozen_notes_refund/src/main.nr` come from [Oxide main](https://github.com/aztec-labs-eng/oxide/tree/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc).

The [build record](build-parameters.json) identifies the source revision, package roots and version-specific build inputs.

## Prerequisites

Use Git, Python 3, Lean 4.35.0, Lake, gzip and base64. The importer and library must come from acir-lean commit `7c69f219ae69c395865fd2a0ed731f877591306f`. The build reads the three archived artifacts from the pinned Oxide commit. Run `git rev-parse HEAD` in the acir-lean checkout and `lean --version` there to check its revision and toolchain. The check script uses bubblewrap by default.

## Replay a translation

From the agent review root, set `OXIDE_SOURCE` to an Oxide checkout containing commit `71a9b78c6e3f76a0cf3033ea104d07c59abf01bc` and `ACIR_LEAN_SOURCE` to the clean pinned tool checkout. Run this command with the desired refund package name.

```bash
python3 helper/global/replay_translation.py unprocessed_deposit_refund \
  --oxide "$OXIDE_SOURCE" --acir-lean "$ACIR_LEAN_SOURCE"
```

The other entries are `frozen_deposits_refund` and `frozen_notes_refund`. Replay checks the SHA-256 digest of the archived JSON, regenerates the certificate and ABI names, compares them with the tracked Lean files, checks the certificate against the original JSON and compiles the ABI witness equalities. Expect a `certificate ok` line and exit status zero. On this host the freshly generated certificate modules ran inside the workspace sandbox with `ACIR_SANDBOX=auto` because nested bubblewrap was unavailable.

## Compiler correspondence

The kernel statements use the acir-lean semantics pinned above. Applying them to the intended opcode behavior of the shipped Noir `1.0.0-rc.3` programs requires the compiler correspondence assumption in the [build record](build-parameters.json). The certificate establishes the program bytes. Acceptance and the refund requirements have separate proof obligations.

## Replay satisfiability

After replaying a translation, compile its concrete witness, ABI relation and existential theorem with the same tool checkout.

```bash
python3 noir-projects/shared_proof_support/satisfiability/helper/global/replay.py unprocessed_deposit_refund \
  --acir-lean "$ACIR_LEAN_SOURCE"
```

The other two entries use the same command with the corresponding package name. Successful replay exits zero and prints the axioms of the package's `satisfiable` theorem. The concrete assignments are in the tracked `Witness.lean` modules.

## Replay property proofs

After replaying the translation and satisfiability for an entry, run the property checker with the pinned acir-lean checkout.

```bash
python3 noir-projects/shared_proof_support/properties/helper/global/replay.py unprocessed_deposit_refund \
  --acir-lean "$ACIR_LEAN_SOURCE"
```

The other entries use their package names. Each run compiles the property sources and their shared proof modules in an empty module directory, reuses the already checked translation and satisfiability dependencies, and queries the kernel for every public property theorem. The process exits zero on success. Compare the printed declarations with the per-entry records in [build-parameters.json](build-parameters.json). The [agent review report](README.md) lists the proved claims and remaining obligations.

## Replay

To regenerate all three translations from the shipped artifacts, compile every published satisfiability and property proof in fresh formalization storage, and compare the kernel axiom inventories with the release record, run this from a clean checkout.

```bash
python3 helper/global/replay_release.py \
  --oxide "$OXIDE_SOURCE" --acir-lean "$ACIR_LEAN_SOURCE" --rebuild
```

The command takes an exclusive finalization lock, applies the documented `ACIR_SANDBOX=auto` fallback when the caller has not selected another mode, stops at the first failed phase, and stores its logs under `.agent/v001/logs/final-release/`. Success ends with `release replay passed: 105 credited declarations`.

If the process was interrupted after a phase completed and the tracked inputs still match, add `--resume` to reuse the recorded final-release checkpoints.
