# Inputs of the run `oxide/acir/2026-12-10`

| Item | Value |
| --- | --- |
| Project | [`aztec-labs-eng/oxide`](https://github.com/aztec-labs-eng/oxide/tree/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc) at `71a9b78c6e3f76a0cf3033ea104d07c59abf01bc` |
| Circuits | `unprocessed_deposit_refund`, `frozen_deposits_refund`, `frozen_notes_refund` |
| Skill | `noir-circuit-audit-acir` from `LeastAuthority/ai-tooling`, branch `skills/noir-to-lean-acir`, commit `7217d71` (with the specification decisions) |
| Tool | acir-lean at `7c69f219ae69c395865fd2a0ed731f877591306f` |
| Agent | Codex CLI 0.167.1, model `gpt-6.2-astra`, reasoning effort `xhigh` |
| Sandbox | Write access to the run folder, network off. A command that needed the network ran after a separate approval. |
| Session | `01a25f0b-222a-7651-b70d-6cb2b42efaf1`, 10 December 2026, 08:25 to 09:46 UTC |
| Specification guide | [`refund-circuit-spec-status.md`](refund-circuit-spec-status.md) in this folder, SHA-256 `be0c3a42547b9e98cec0cddd40e18903829bffd6169b896862ca7d79b27c5ed6`. The build record of the run names the same digest. |

## Run folder

The agent started in a folder with these entries:

| Entry | Content |
| --- | --- |
| `oxide/` | A clone of the project at the revision above, with the specification guide as an untracked file |
| `acir-lean/` | A clone of the tool at the revision above, built |
| `toolchain/`, `bin/` | nargo 1.0.0, bb 6.0.0 and Python 3 |

## Messages of the user

The paths are shortened to the run folder.

1. `$noir-circuit-audit-acir use the skill to formally verify the oxide circuits.`
2. `use the proposed scope, and use ./oxide/refund-circuit-spec-status.md for the spec part as a guide to find the spec items`
3. `Proceed with the shipped bytes and record the assumption`

## Notes

- The tool revision of this run is three commits behind `344c489`. One of these commits (`db56be4`) corrects the certificate check. The checks of this run were not repeated with the corrected check.
- The compiled programs in the project name Noir `1.0.0-rc.3`, and the tool targets Noir `1.0.0`. The third message accepts this difference as a recorded assumption.
