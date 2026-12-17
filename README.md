# Formal verification examples

Each run branch of this repository holds one formal verification run on a circuit project. A run is the unchanged output of an audit skill: the specifications, the proposition tables, the Lean proofs, the trust reports and the replay instructions. The `README.md` of a branch gives the results of that run.

The branch `main` holds this index, the inputs of each run, and notes on what was checked after a run.

## Runs

| Branch | Project | Route | Date | State that the run reports | Inputs and notes |
| --- | --- | --- | --- | --- | --- |
| [`oxide/acir/2026-12-10`](https://github.com/jilgolfo/fv-examples/tree/oxide/acir/2026-12-10) at [`39c4541`](https://github.com/jilgolfo/fv-examples/tree/39c4541192b88c2997dfba30def0a0766fb7cb90) | [Oxide](https://github.com/aztec-labs-eng/oxide/tree/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc), three refund circuits | Noir → ACIR → Lean with acir-lean | 10 December 2026 | The ACIR of all three circuits is certified, and each circuit has a satisfiability proof. Of 54 rows, 12 are verified, 40 partially verified and 2 disproved: the batch layout (P5.1) of the two batch circuits. The clean release replay passed. The run did not execute its end-to-end test of the verifier. | [Inputs](inputs/oxide-acir-2026-12-10/README.md) · [Checks after the run](notes/oxide-acir-2026-12-10.md) |
| [`order-band/lampe/2026-12-17/working`](https://github.com/jilgolfo/fv-examples/tree/order-band/lampe/2026-12-17/working) at [`6f9184a`](https://github.com/jilgolfo/fv-examples/tree/6f9184ad682c5659d74887518f5feae5ce28ba27) · [`…/deliverable`](https://github.com/jilgolfo/fv-examples/tree/order-band/lampe/2026-12-17/deliverable) at [`acf385e`](https://github.com/jilgolfo/fv-examples/tree/acf385eecfb358ba4a99138c1f1bb55600eb1765) | [Order band](https://github.com/jilgolfo/fv-examples/tree/order-band/source), two test circuits written for these runs | Noir → Lampe → Lean, skill unchanged | 17 December 2026 | Both circuits have a satisfiability proof. Of 17 rows, 10 are proved and 7 refuted. Soundness of both circuits is refuted: the bid may equal the floor, the price may equal the lower limit, and a zero tick is accepted. Completeness of `price_band` is refuted: an interior price is rejected after the width is rounded down. The endpoint findings depend on the strict reading that the agent adopted. The clean rebuild passed. | [Inputs](inputs/order-band-lampe-2026-12-17/README.md) · [Comparison of the two runs](notes/order-band-2026-12-17.md) |
| [`order-band/lampe-compare-readings/2026-12-16/working`](https://github.com/jilgolfo/fv-examples/tree/order-band/lampe-compare-readings/2026-12-16/working) at [`dc5f225`](https://github.com/jilgolfo/fv-examples/tree/dc5f22577636fffc20880f37b118b39945dd2d2c) · [`…/deliverable`](https://github.com/jilgolfo/fv-examples/tree/order-band/lampe-compare-readings/2026-12-16/deliverable) at [`3621685`](https://github.com/jilgolfo/fv-examples/tree/3621685e1cae81ee2a7abf3e4689f9f6babfad91) | [Order band](https://github.com/jilgolfo/fv-examples/tree/order-band/source), the same two circuits | Noir → Lampe → Lean, skill with the proposed table "Readings compared" | 16 December 2026 | Both circuits have a satisfiability proof. Of 17 rows, 12 are verified and 5 refuted. Soundness of both circuits is refuted: both accept their lower endpoint, and `price_band` accepts a zero tick. Completeness of both holds under the adopted readings. The endpoint findings depend on the strict reading that the agent adopted. The decision records compare every reading considered. The clean replay passed. | [Inputs](inputs/order-band-lampe-compare-readings-2026-12-16/README.md) · [Comparison of the two runs](notes/order-band-2026-12-17.md) |

The column "State that the run reports" repeats the report of the run. It is not an independent review. Checks that were made after a run are in its notes.

## Branch names

A branch has the name `<project>/<route>/<date of the run>`. A finished run is not changed. A new attempt gets a new branch.

- **Two branches for one run.** A skill that keeps a working record and a separate report gives two branches: `<project>/<route>/<date>/working` and `<project>/<route>/<date>/deliverable`.
- **A changed skill.** The route names the variant, for example `lampe` for the skill as it is and `lampe-compare-readings` for the skill with that change.
- **A project without a repository of its own.** Its source is the branch `<project>/source`.

## Add a run

A run is a branch without a parent in the checkout where the agent worked. Fetch it under its new name, then push it.

```sh
git fetch <path of that checkout> <branch of the run>:refs/heads/<project>/<route>/<date>
git push -u origin <project>/<route>/<date>
```

Then, on `main`, add a row to the table and a folder `inputs/<project>-<route>-<date>/` with the prompt, the settings and each input file that the run does not contain. Put checks that were made after the run into `notes/<project>-<route>-<date>.md`. Runs that belong together can share one note.
