# Checking the Lean proofs

## Source and scope

Order band agent review of local main at `5b6bf5abf33226d656a7b412a06995fd51d428ba`. The two entries are [bid_range](crates/bid_range/src/main.nr) and [price_band](crates/price_band/src/main.nr), both at main.

The [build record](build-parameters.json) identifies the source revision, package roots and version-specific build inputs.

## Prerequisites

Use Git 2.54.0 (`git --version`), Python 3.12.16 (`python3 --version`), Rust and Cargo 1.90.0 (`rustc +1.90.0 --version`, `cargo +1.90.0 --version`) and [Lean 4.29.1](lean-toolchain) with bundled Lake 5.0.0-src+f72c35b (`lean --version`, `lake --version`). Select with `rustup toolchain install 1.90.0` and `elan toolchain install leanprover/lean4:v4.29.1`. Replay fetches Lampe f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4, its locked Noir frontend and the [Lake dependencies](lake-manifest.json) over the network.

Check availability and compare the installed versions with those pins before replay. If a required tool is missing or mismatched, tell the user which version is needed, give the applicable installation or selection command, and ask them to install or select it before continuing.

## Replay

From this checkout root run `python3 shared_proof_support/helper/global/replay.py translate` to regenerate the two entries, compare and compile them and check all six definitions. Expect `PASS 6 declarations`.

Check one sample with `python3 shared_proof_support/helper/global/replay.py check bid_range sat` or `python3 shared_proof_support/helper/global/replay.py check price_band sat`. Both print `PASS 6 declarations`.

Use the scoped command for the proof under review. Reserve the clean full replay for final verification. Tracked sources and pinned dependencies must suffice in a new checkout. The replay may create ignored local directories under `.agent/` and `helper/local/`.
