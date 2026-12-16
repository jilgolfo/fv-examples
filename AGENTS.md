# Checking the Lean proofs

## Source and scope

This agent review covers [rln.nr on main](https://github.com/jilgolfo/rln.nr-jilgolfo/tree/f48fc4455a643ec4772fa8e41ae99582e41110cb) at `f48fc4455a643ec4772fa8e41ae99582e41110cb`. The [signal](crates/signal/src/main.nr) and [withdraw](crates/withdraw/src/main.nr) binaries share the unmodified workspace. The signal program also loads [utils.nr](crates/signal/src/utils.nr).

The [build record](build-parameters.json) identifies the source revision, package roots and version-specific build inputs.

## Prerequisites

Git 2.54.0 was used for this source snapshot. Run `git --version` to check Git.

Check availability and compare the installed versions with those pins before replay. If a required tool is missing or mismatched, tell the user which version is needed, give the applicable installation or selection command, and ask them to install or select it before continuing.

## Replay

This revision contains the selected Noir source. There are no Lean proofs to replay yet.

Use the scoped command for the proof under review. Reserve the clean full replay for final verification. Tracked sources and pinned dependencies must suffice in a new checkout. The replay may create ignored local directories under `.agent/` and `helper/local/`.
