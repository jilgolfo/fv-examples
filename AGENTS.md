# Checking the Lean proofs

## Source and scope

Order band, local repository `order-band`, branch `main`, commit `5b6bf5abf33226d656a7b412a06995fd51d428ba`. The selected entries are [bid_range](crates/bid_range/src/main.nr) and [price_band](crates/price_band/src/main.nr), each at `main`.

The [build record](build-parameters.json) identifies the source revision, package roots and version-specific build inputs.

## Prerequisites

Git 2.54.0 (`git --version`) was used for initialization.

Check availability and compare the installed versions with those pins before replay. If a required tool is missing or mismatched, tell the user which version is needed, give the applicable installation or selection command, and ask them to install or select it before continuing.

## Replay

This revision contains the selected Noir sources. There are no Lean proofs to replay yet.

Use the scoped command for the proof under review. Reserve the clean full replay for final verification. Tracked sources and pinned dependencies must suffice in a new checkout. The replay may create ignored local directories under `.agent/` and `helper/local/`.
