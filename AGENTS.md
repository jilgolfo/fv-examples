# Checking the Lean proofs

## Source and scope

Order band, local repository `order-band`, branch `main`, commit `5b6bf5abf33226d656a7b412a06995fd51d428ba`. The selected entries are [bid_range](crates/bid_range/src/main.nr) and [price_band](crates/price_band/src/main.nr), each at `main`.

The [build record](build-parameters.json) identifies the source revision, package roots and version-specific build inputs.

## Prerequisites

Use Git 2.54.0 (`git --version`), Python 3.12.16 (`python3 --version`), Bash (`bash --version`), GNU coreutils, diffutils and sed. Check Rust and Cargo 1.90.0 with `rustc +1.90.0 --version` and `cargo +1.90.0 --version`. From this root `lean --version` and `lake --version` should report [Lean 4.29.1](lean-toolchain) and Lake 5.0.0-src+f72c35b. Use rustup and elan to select these toolchains. The script downloads Lampe f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4, its locked Cargo dependencies including Noir 74d6be658e1ad252f87943292ba09bdd4da80bd4, and the locked Lake packages and mathlib cache.

Check availability and compare the installed versions with those pins before replay. If a required tool is missing or mismatched, tell the user which version is needed, give the applicable installation or selection command, and ask them to install or select it before continuing.

## Replay

Run `bash helper/global/replay.sh bid_range price_band` to regenerate the unpatched packages, compare the emitted files, validate dependency pins and build their Lean definitions. Check a witness with `bash helper/global/check.sh bid_range satisfiability` or substitute `price_band`. A successful proof prints only the three standard Lean axioms.

Use the scoped command for the proof under review. Reserve the clean full replay for final verification. Tracked sources and pinned dependencies must suffice in a new checkout. The replay may create ignored local directories under `.agent/` and `helper/local/`.
