# Checking the Lean proofs

## Source and scope

Order band, local repository `order-band`, branch `main`, commit `5b6bf5abf33226d656a7b412a06995fd51d428ba`. Release v001. The selected entries are [bid_range](crates/bid_range/src/main.nr) and [price_band](crates/price_band/src/main.nr), each at `main`.

The [build record](build-parameters.json) identifies the source revision, package roots and version-specific build inputs.

## Prerequisites

Use Git 2.54.0 (`git --version`), Python 3.12.16 (`python3 --version`), Bash (`bash --version`), GNU coreutils, diffutils and sed. Check Rust and Cargo 1.90.0 with `rustc +1.90.0 --version` and `cargo +1.90.0 --version`. From this root `lean --version` and `lake --version` should report [Lean 4.29.1](lean-toolchain) and Lake 5.0.0-src+f72c35b. Use rustup and elan to select these toolchains. The script downloads Lampe f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4, its locked Cargo dependencies including Noir 74d6be658e1ad252f87943292ba09bdd4da80bd4, and the locked Lake packages and mathlib cache.

Check availability and compare the installed versions with those pins before replay. If a required tool is missing or mismatched, tell the user which version is needed, give the applicable installation or selection command, and ask them to install or select it before continuing.

## Replay

Start at the checkout root. Run the following to check the positive-tick result.

```sh
bash helper/global/check.sh price_band 5
```

The first argument selects `bid_range` or `price_band`. The second is the numeric proof folder ID from the [build record](build-parameters.json), or `satisfiability` for the witness. For example, `bash helper/global/check.sh bid_range satisfiability` checks the sealed bid witness. Use `bash helper/global/replay.sh bid_range price_band` to check translations alone.

For a clean verification of all published results, run from a fresh checkout with network access to the pinned dependencies.

```sh
bash helper/global/check.sh all
```

The script verifies source hashes, stages unpatched files under `.agent/v001/work/transpile`, regenerates Lean and compares the output after fixing the generated Lake dependency paths. It builds with the pinned Lampe runtime and standard library, then compiles the selected import closure into new storage. It checks full axiom names with `Lean.collectAxioms`. Lake may reuse matching third-party objects. The full command ends with `PASS 74 declarations in 25 proof modules and 2 translations`. A scoped run reports just its closure. A failure exits nonzero. A pass confirms the recorded proofs, including refutations. Check the proposition status and linked case analysis before relying on any guarantee.
