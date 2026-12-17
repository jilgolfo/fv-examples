# Inputs of the run `order-band/lampe-compare-readings/2026-12-16`

This run used the skill with one proposed change, the table "Readings compared". The control run with the unchanged skill is [`order-band/lampe/2026-12-17`](../order-band-lampe-2026-12-17/README.md).

| Item | Value |
| --- | --- |
| Project | Order band, branch [`order-band/source`](https://github.com/jilgolfo/fv-examples/tree/order-band/source) of this repository at `5b6bf5abf33226d656a7b412a06995fd51d428ba`. It is a test example written for these runs and has no repository of its own. |
| Circuits | `bid_range`, `price_band` |
| Skill | `noir-circuit-audit` from `LeastAuthority/ai-tooling`, branch `main`, commit `553b5d9`, with [`compare-readings.patch`](compare-readings.patch) applied |
| Translator | Lampe, `PlanetMacro/lampe` at `f95ffc03fa5d01b148a14c1e3fa0e7897f8db9e4` |
| Agent | Codex CLI 0.177.4, model `gpt-6.3-astra`, reasoning effort `high` |
| Sandbox | Write access to the run folder and to the Cargo, Nargo and Mathlib caches. Network on. No approval prompts. The folders of the other runs and of the notes on this example were closed for the agent. |
| Session | `01a27f3f-ee32-71b2-9650-edae1e1dc5f2`, 16 December 2026, 14:30 to 14:55 UTC |
| Specification | `docs/specification.md` of the project, SHA-256 `c53972e3fbb8957da775e957367f623aa14ee3c0155431ff87a71e275a15b76f` |
| Result | Branch `…/working` at `dc5f22577636fffc20880f37b118b39945dd2d2c`, branch `…/deliverable` at `3621685e1cae81ee2a7abf3e4689f9f6babfad91` |

## The change to the skill

The patch has three edits, 18 added lines and 2 changed ones. It is a proposal and is not on any branch of `ai-tooling`.

1. **`5_Property_Proofs/SKILL.md`:** a new subsection at the end of the game section, "Compare the readings of a decision". For each decision whose readings allow different assignments, the agent states for every reading considered whether soundness and completeness of the affected rows would hold under it. A failing cell needs a checked assignment. The comparison never changes the decision, and each decision's comparison is its own numbered step. One clause in "When to stop" makes the comparison required.
2. **`assets/templates/SPEC_DECISIONS.template.md`:** a second table in section 2, "Readings compared".
3. **`4_Spec_Gen/SKILL.md`:** five words, so that stage 4 leaves the new table to stage 5.

The decision rule, the four sections of the decision record, the deliverable templates and the helper script are unchanged.

## Run folder

The agent started in a folder with these entries:

| Entry | Content |
| --- | --- |
| `order-band/` | The project at the revision above, as a local repository without a remote |
| `lampe/` | A clone of the translator at the revision above |
| `.agents/skills/noir-to-lean/` | A copy of the skill at the commit above with the patch applied |
| `AGENTS.md` | Notes for the agent: the network works inside the sandbox, no escalation, the repository has no remote |

Nothing that the agent could read said that its skill copy was changed.

## Messages of the user

1. `$noir-circuit-audit verify all circuits`
2. `yes use this setup`

The second message answers the intake question of the agent: use the setup of the run folder for a fresh review of the project at `5b6bf5a`, covering both circuits, with the supplied Lampe, `docs/specification.md` and local file links?

## Notes

- The run folder was not told that a second run exists. The two run folders were closed to each other.
- Nobody sent a review message after the first pass. The decisions of the run are still marked "human review pending".
