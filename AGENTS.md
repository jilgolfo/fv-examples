# Checking the Lean proofs

## Source and scope

Ledger circuits on local main at 035ae05d04fcd0d5a04a8b6a37d9181d30465675 includes main in each of [order_total](crates/order_total/src/main.nr), [mid_price](crates/mid_price/src/main.nr), [payout_choice](crates/payout_choice/src/main.nr), [quota_slot](crates/quota_slot/src/main.nr), [pool_fee](crates/pool_fee/src/main.nr), [allow_list](crates/allow_list/src/main.nr), [note_pair](crates/note_pair/src/main.nr), [scale_factor](crates/scale_factor/src/main.nr), [secret_commitment](crates/secret_commitment/src/main.nr).

The [build record](build-parameters.json) identifies the source revision, package roots and version-specific build inputs.

## Prerequisites

Use Git, Python 3.12, Rust 1.90.0 (rustc +1.90.0 --version), Lean and Lake 4.29.1 (lean --version and lake --version). See [pins](build-parameters.json) and [Elan selection](lean-toolchain). Install with `rustup toolchain install 1.90.0` and `elan toolchain install leanprover/lean4:v4.29.1`.

Check availability and compare the installed versions with those pins before replay. If a required tool is missing or mismatched, tell the user which version is needed, give the applicable installation or selection command, and ask them to install or select it before continuing.

## Replay

Run `python3 helper/global/replay.py payout_choice` for one package or omit the package for all. The script fetches pinned dependencies, compares extraction, compiles Lean and prints kernel dependency counts. The scoped command checks 16 modules and matches 45 declarations. The full command checks 111 modules and matches 138 declarations. Success requires exit zero and a match with the [kernel inventory](helper/global/kernel.json). Use a fresh clone for a clean build. Internet access is required for initial provisioning. A documented open claim remains open after successful replay.

Use the scoped command for the proof under review. Reserve the clean full replay for final verification. Tracked sources and pinned dependencies must suffice in a new checkout. The replay may create ignored local directories under `.agent/` and `helper/local/`.

Use the default local dependency directory or set `LEDGER_LAMPE` to an existing clean checkout at the pinned revision with its matching third-party builds. The script runs Cargo with the locked Noir frontend and Lake with the standard library from that same checkout. Elan and Rustup must resolve the pinned toolchains. Run from a path with no component named `src` so Lampe derives the same module names. Python optimization must be off for the consistency checks.

The [proposition lists](README.md#circuits) and [build record](build-parameters.json) map each claim to its proof file and trust report. Each property file declares `Ledger.<package>.claim<number>`. A refutation checks a counterexample. A partial result checks only the scope described in its report. The native decision names include compiler-generated suffixes, so use the pinned versions.
