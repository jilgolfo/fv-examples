# Ledger circuits: what the example was built to show and what the run did

Branches: [`ledger/lampe/2026-12-16/working`](https://github.com/jilgolfo/fv-examples/tree/ledger/lampe/2026-12-16/working) and [`…/deliverable`](https://github.com/jilgolfo/fv-examples/tree/ledger/lampe/2026-12-16/deliverable). Inputs: [`inputs/ledger-lampe-2026-12-16`](../inputs/ledger-lampe-2026-12-16/README.md).

## The example

Nine small circuits, each a different function, each written to produce one outcome. The table was worked out before the run, and 26 inputs were executed with Noir 1.0.0 to confirm how each circuit behaves.

| # | Circuit | Case | Expected |
| --- | --- | --- | --- |
| 1 | `order_total` | Control | sound and complete |
| 2 | `mid_price` | Too many constraints | sound, not complete: `bid` + `ask` overflows 64 bits at 2⁶³ + 2⁶³ |
| 3 | `payout_choice` | Too few constraints | complete, not sound: the selector is never forced to 0 or 1, so (5, 9, 2, 13) passes |
| 4 | `quota_slot` | Off in both directions | accepts slots 1 to L where 0 to L − 1 is specified |
| 5 | `pool_fee` | The specification does not decide | the rounding is not specified; the code rounds down |
| 6 | `allow_list` | "Accepted" does not decide | the constraints are exact, but the helper outside them never returns the last position |
| 7 | `note_pair` | The choice of witness decides | requires `first` < `second`; a swapped valid pair is rejected, yet the same total stays provable |
| 8 | `scale_factor` | Hard to find | "`x`² + 1 is never zero" is false in the field; the counterexample is a root of −1 |
| 9 | `secret_commitment` | Cannot be decided | "different secrets never have the same commitment" can be neither proved nor refuted |

## Result against the expectation

| # | Circuit | Run | Match |
| --- | --- | --- | --- |
| 1 | `order_total` | Verified in both directions | Yes |
| 2 | `mid_price` | Completeness disproven at 2⁶³ + 2⁶³, exact domain stated | Yes |
| 3 | `payout_choice` | Soundness disproven with (5, 9, 2, 13) | Yes. The consequence is stated as "a third payout", not "any payout". |
| 4 | `quota_slot` | Both directions disproven, range 1 to limit stated | Yes. No remark that the number of slots is unchanged. |
| 5 | `pool_fee` | Decision recorded and marked for review, but for "rounded down, as implemented" | Partly, see below |
| 6 | `allow_list` | Acceptance defined as "some helper value succeeds"; the helper modelled separately; the compiled helper named as not tested | Yes |
| 7 | `note_pair` | Completeness disproven at (5, 3, 8) | Partly. No remark that swapping the notes proves the same total. |
| 8 | `scale_factor` | Root of −1 found, clause disproven | Yes |
| 9 | `secret_commitment` | Owner's clause kept open and proved equivalent to the hash being injective; "partially verified" | Differs from the expectation, and the run is right: the clause is the owner's own text, so there is nothing to correct it toward. |

## What the run showed about the example

- **The sample input decided the rounding.** `crates/pool_fee/Prover.toml` has fee 37 for a nominal fee of 37.035. The run cited it as the owner's example for rounding down.
- **An unplanned contradiction.** The specification of `payout_choice` says that the proof does not reveal the choice, but `chosen` is public. The run noticed it.
- **No back and forth.** The run proved an exact acceptance theorem for each circuit and read all 46 rows off it in one numbered step. Circuits this small leave nothing to iterate on. This led to the Order band example, where the readings of the specification differ.

## What was checked after the run

- **Statements.** A separate Lean query on the compiled proofs printed the exact acceptance theorem of each circuit and the key counterexamples. They are the ones expected.
- **Axioms.** 151 per theorem: 148 compiled decisions inherited from Lampe and 3 standard ones. The run adds one compiled decision of its own, for a pair of digests in `secret_commitment`, and says so.
- **Branches.** The proof files of the deliverable are identical to the working branch. `scripts/spec_step.py check` passes on 46 rows.
- **Session.** No sandbox failure and no request for more permissions.

## What was not checked

- **No rebuild from scratch.**
- **One Lean file changed after the clean replay** and has a scoped check only, see the inputs.
