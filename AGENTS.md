# Checking the Lean proofs

## Source and scope

The entries `noir-projects/unprocessed_deposit_refund/src/main.nr`, `noir-projects/frozen_deposits_refund/src/main.nr`, `noir-projects/frozen_notes_refund/src/main.nr` come from [Oxide main](https://github.com/aztec-labs-eng/oxide/tree/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc).

The [build record](build-parameters.json) identifies the source revision, package roots and version-specific build inputs.

## Prerequisites

Initialization used Git 2.54.0. Check the installed version with `git --version`.

Check availability and compare the installed versions with those pins before replay. If a required tool is missing or mismatched, tell the user which version is needed, give the applicable installation or selection command, and ask them to install or select it before continuing.

## Replay

This revision contains the pinned Noir source. Lean proof replay becomes available as proofs are checked.

Use the scoped command for the proof under review. Reserve the clean full replay for final verification. Tracked sources and pinned dependencies must suffice in a new checkout. The replay may create ignored local directories under `.agent/` and `helper/local/`.
