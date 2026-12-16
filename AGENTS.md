# Checking the Lean proofs

## Source and scope

Ledger circuits on local main at 035ae05d04fcd0d5a04a8b6a37d9181d30465675 includes main in each of [order_total](crates/order_total/src/main.nr), [mid_price](crates/mid_price/src/main.nr), [payout_choice](crates/payout_choice/src/main.nr), [quota_slot](crates/quota_slot/src/main.nr), [pool_fee](crates/pool_fee/src/main.nr), [allow_list](crates/allow_list/src/main.nr), [note_pair](crates/note_pair/src/main.nr), [scale_factor](crates/scale_factor/src/main.nr), [secret_commitment](crates/secret_commitment/src/main.nr).

The [build record](build-parameters.json) identifies the source revision, package roots and version-specific build inputs.

## Prerequisites

Git (git --version) suffices for source inspection.

Check availability and compare the installed versions with those pins before replay. If a required tool is missing or mismatched, tell the user which version is needed, give the applicable installation or selection command, and ask them to install or select it before continuing.

## Replay

This revision contains the selected Noir source with no Lean proofs yet.

Use the scoped command for the proof under review. Reserve the clean full replay for final verification. Tracked sources and pinned dependencies must suffice in a new checkout. The replay may create ignored local directories under `.agent/` and `helper/local/`.
