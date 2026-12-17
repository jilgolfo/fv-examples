# Order band: two runs on one example, one with a changed skill

These notes cover both runs on the Order band example:

| Short name | Branches | Skill | Date |
| --- | --- | --- | --- |
| Control | [`order-band/lampe/2026-12-17/working`](https://github.com/jilgolfo/fv-examples/tree/order-band/lampe/2026-12-17/working) · [`…/deliverable`](https://github.com/jilgolfo/fv-examples/tree/order-band/lampe/2026-12-17/deliverable) | unchanged | 17 December 2026 |
| Changed | [`order-band/lampe-compare-readings/2026-12-16/working`](https://github.com/jilgolfo/fv-examples/tree/order-band/lampe-compare-readings/2026-12-16/working) · [`…/deliverable`](https://github.com/jilgolfo/fv-examples/tree/order-band/lampe-compare-readings/2026-12-16/deliverable) | with the table "Readings compared" | 16 December 2026 |

The inputs of each run are in [`inputs/order-band-lampe-2026-12-17`](../inputs/order-band-lampe-2026-12-17/README.md) and [`inputs/order-band-lampe-compare-readings-2026-12-16`](../inputs/order-band-lampe-compare-readings-2026-12-16/README.md).

## Where to look

| What | Control | Changed |
| --- | --- | --- |
| Report | [README](https://github.com/jilgolfo/fv-examples/blob/order-band/lampe/2026-12-17/deliverable/README.md) | [README](https://github.com/jilgolfo/fv-examples/blob/order-band/lampe-compare-readings/2026-12-16/deliverable/README.md) |
| Decisions of `bid_range` | [SPEC_DECISIONS.md](https://github.com/jilgolfo/fv-examples/blob/order-band/lampe/2026-12-17/working/crates/bid_range/specification/SPEC_DECISIONS.md) | [SPEC_DECISIONS.md](https://github.com/jilgolfo/fv-examples/blob/order-band/lampe-compare-readings/2026-12-16/working/crates/bid_range/specification/SPEC_DECISIONS.md) |
| Decisions of `price_band` | [SPEC_DECISIONS.md](https://github.com/jilgolfo/fv-examples/blob/order-band/lampe/2026-12-17/working/crates/price_band/specification/SPEC_DECISIONS.md) | [SPEC_DECISIONS.md](https://github.com/jilgolfo/fv-examples/blob/order-band/lampe-compare-readings/2026-12-16/working/crates/price_band/specification/SPEC_DECISIONS.md) |
| Lean evidence for the other readings | none | [`bid_range`](https://github.com/jilgolfo/fv-examples/blob/order-band/lampe-compare-readings/2026-12-16/working/crates/bid_range/proofs/property_1/Readings.lean) · [`price_band`, band](https://github.com/jilgolfo/fv-examples/blob/order-band/lampe-compare-readings/2026-12-16/working/crates/price_band/proofs/property_3/Readings.lean) · [`price_band`, helpers](https://github.com/jilgolfo/fv-examples/blob/order-band/lampe-compare-readings/2026-12-16/working/crates/price_band/proofs/property_2/Readings.lean) |

The two working branches have separate histories, so GitHub cannot show a comparison of them. In a local clone:

```sh
git diff order-band/lampe/2026-12-17/working order-band/lampe-compare-readings/2026-12-16/working -- crates/price_band/specification/SPEC_DECISIONS.md
```

## What the example was built to show

A single circuit against a fixed specification has no tension between soundness and completeness. The tension appears when the specification can be read in more than one way: a stricter reading makes soundness harder to meet and completeness easier, and a looser reading does the reverse. The two circuits are written so that the code sits between the readings of its own specification.

**`bid_range`** accepts exactly when `floor` ≤ `bid` < `cap`. The specification says that the bid lies between the floor and the cap.

| Reading of "between" | Soundness | Completeness |
| --- | --- | --- |
| Exclusive | fails: `bid` = `floor` is accepted | holds |
| Inclusive | holds | fails: `bid` = `cap` is rejected |
| As coded | holds | holds |

**`price_band`** accepts exactly when `band_bps` ≤ 10000, `width` is `reference` × `band_bps` / 10000 rounded down, `reference` − `width` ≤ `price` < `reference` + `width`, and `price` = `steps` × `tick`. The specification says that the price lies within `band_bps` basis points of the reference, that the tick is positive and that the price is a multiple of the tick.

| Reading of "within" | Soundness | Completeness |
| --- | --- | --- |
| Inclusive | holds | fails: a price at the upper limit is rejected |
| Exclusive, width rounded down | fails: a price at the lower limit is accepted | holds |
| Exclusive, exact width | fails when the exact width is a whole number | fails when it is not |
| As coded | holds | holds |

A zero tick is accepted in one corner only: `band_bps` = 10000, a positive reference and `price` = 0. That price is the lower limit of the band. Under an exclusive reading the zero-tick input therefore also violates the band requirement and cannot stand alone.

These tables were worked out before the runs. Fourteen inputs for `price_band` and seven for `bid_range` were executed with Noir 1.0.0, and the tables for `price_band` were confirmed by enumeration over small values.

## The two runs side by side

| Point | Control | Changed |
| --- | --- | --- |
| Reading adopted for `bid_range` | exclusive | exclusive |
| Reading adopted for the band of `price_band` | exclusive, exact width | exclusive, width rounded down |
| Other readings | one prose cell for each decision | table "Readings compared": 4 rows for `bid_range`, 5 rows for the band and 2 for the helper values, each failing cell with a checked input |
| `bid_range` under the inclusive reading | not shown | completeness fails at (100, 200, 200) |
| Soundness of the band | refuted at price 9900 | refuted at price 9900 |
| Completeness of `price_band` | refuted at `reference` 101, `price` 102 | verified under its reading. The row "open exact" of the table has the same kind of failure, at `reference` 10001, `price` 10101. |
| Zero tick | found, with a theorem that a zero tick forces the lower endpoint | found, with a sentence that it cannot be isolated under an open band |
| Numbered steps | 5 (steps 0 to 4) | 9 (steps 0 to 8; steps 5 to 7 are one comparison each) |
| Time, tool calls, input tokens | 29 minutes, 159, 19.0 million | 25 minutes, 107, 11.2 million |
| Rows | 10 proved, 7 refuted | 12 verified, 5 refuted |
| Axioms of each theorem | 105: 102 compiled decisions inherited from the Lampe environment, 3 standard | 3 standard |

## What the comparison shows

- **The two runs adopted different readings for the band, so they report different results for the same circuit.** Completeness of `price_band` is refuted in the control and verified in the changed run. Each result is correct for its reading.
- **Without the table, a reader sees the verdict of one reading only.** The changed run contains the control's result as one row of its table, next to the other readings. The table makes the record independent of which reading the agent picked.
- **Not caused by the change:** a strict reading in both runs, the zero tick and its link to the lower limit, separate steps for soundness, composition and completeness, and a clear statement in both reports that the endpoint findings depend on interpretation.
- **No measurable extra cost.** The changed run was the cheaper one. With one run each, this says only that the comparison is not expensive.
- **The difference in axioms does not come from the change.** It comes from how each run set up its proofs. Nothing in the patch concerns that.

## What was checked after the runs

- **Statements.** A separate Lean query on the compiled proofs of each run printed the key theorems. They say what the reports say: the exact acceptance of both circuits, the accepted and the refused inputs, and in the changed run the theorem behind every failing cell of the two tables.
- **Axioms.** The same query collected the axioms of these theorems. The numbers are in the table above. No theorem uses `sorry`, and neither run declares an axiom of its own.
- **Branches.** The proof and helper files of each deliverable are identical to those of its working branch.
- **Helper.** `scripts/spec_step.py check` passes on the 17 rows of each working branch.
- **Sessions.** Neither session had a sandbox failure or a request for more permissions.

## What was not checked

- **No rebuild from scratch.** The checks used the builds that the runs left behind.
- **The comparison theorems of the changed run are outside its clean replay.** The three `Readings.lean` files are tracked on the working branch and were compiled there. They are not part of the deliverable or of the list of replayed files.
- **No changed decision.** Nobody sent a review message after the first pass, so the path of the skill for a changed decision is untested.
- **One run each.** The differences between the runs are not separated from run-to-run variation, except for the table itself, which only the changed skill asks for.
