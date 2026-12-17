# Inputs of the run `order-band/lampe/2026-12-17`

This is the control run: the skill as it is on `main` of `ai-tooling`. The run with the changed skill is [`order-band/lampe-compare-readings/2026-12-16`](../order-band-lampe-compare-readings-2026-12-16/README.md).

| Item | Value |
| --- | --- |
| Project | Order band, branch [`order-band/source`](https://github.com/jilgolfo/fv-examples/tree/order-band/source) of this repository at `5b6bf5abf33226d656a7b412a06995fd51d428ba`. It is a test example written for these runs and has no repository of its own. |
| Circuits | `bid_range`, `price_band` |
| Skill | `noir-circuit-audit` from `LeastAuthority/ai-tooling`, branch `main`, commit `553b5d9`, unchanged |
| Translator | Lampe, `PlanetMacro/lampe` at `f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4` |
| Agent | Codex CLI 0.177.4, model `gpt-6.3-astra`, reasoning effort `high` |
| Sandbox | Write access to the run folder and to the Cargo, Nargo and Mathlib caches. Network on. No approval prompts. The folders of the other runs and of the notes on this example were closed for the agent. |
| Session | `01a28318-a652-7dc0-8be3-cc821c3ec97f`, 17 December 2026, 08:25 to 08:55 UTC |
| Specification | `docs/specification.md` of the project, SHA-256 `c53972e3fbb8957da775e957367f623aa14ee3c0155431ff87a71e275a15b76f` |
| Result | Branch `…/working` at `6f9184ad682c5659d74887518f5feae5ce28ba27`, branch `…/deliverable` at `acf385eecfb358ba4a99138c1f1bb55600eb1765` |

## Run folder

The agent started in a folder with these entries:

| Entry | Content |
| --- | --- |
| `order-band/` | The project at the revision above, as a local repository without a remote |
| `lampe/` | A clone of the translator at the revision above |
| `.agents/skills/noir-to-lean/` | A copy of the skill at the commit above |
| `AGENTS.md` | Notes for the agent: the network works inside the sandbox, no escalation, the repository has no remote |

## Messages of the user

1. `$noir-circuit-audit verify all circuits`
2. `yes on all three`

The second message answers the three intake questions of the agent:

- Review both `main` functions of the project at `5b6bf5a`, with no exclusions and no separate review of a verifier?
- Use the supplied Lampe, its toolchain and the sample inputs for satisfiability?
- Use `docs/specification.md` as authoritative, derive missing details and record boundary interpretations and their consequences?

## Notes

- The run folder was not told that a second run exists. The two run folders were closed to each other.
- Nobody sent a review message after the first pass. The decisions of the run are still marked "human review pending".
