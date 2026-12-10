# Formal verification examples

Each branch of this repository other than `main` holds one formal verification run on a circuit project. A run is the unchanged output of an audit skill: the specifications, the proposition tables, the Lean proofs, the trust reports and the replay instructions. The `README.md` of a branch gives the results of that run.

The branch `main` holds this index, the inputs of each run, and notes on what was checked after a run.

## Runs

| Branch | Project | Route | Date | State that the run reports | Inputs and notes |
| --- | --- | --- | --- | --- | --- |
| [`oxide/acir/2026-12-10`](https://github.com/jilgolfo/fv-examples/tree/oxide/acir/2026-12-10) at [`39c4541`](https://github.com/jilgolfo/fv-examples/tree/39c4541192b88c2997dfba30def0a0766fb7cb90) | [Oxide](https://github.com/aztec-labs-eng/oxide/tree/71a9b78c6e3f76a0cf3033ea104d07c59abf01bc), three refund circuits | Noir → ACIR → Lean with acir-lean | 10 December 2026 | The ACIR of all three circuits is certified, and each circuit has a satisfiability proof. Of 54 rows, 12 are verified, 40 partially verified and 2 disproved: the batch layout (P5.1) of the two batch circuits. The clean release replay passed. The run did not execute its end-to-end test of the verifier. | [Inputs](inputs/oxide-acir-2026-12-10/README.md) · [Checks after the run](notes/oxide-acir-2026-12-10.md) |

The column "State that the run reports" repeats the report of the run. It is not an independent review. Checks that were made after a run are in its notes.

## Branch names

A branch has the name `<project>/<route>/<date of the run>`. A finished run is not changed. A new attempt gets a new branch.

## Add a run

A run is a branch without a parent in the checkout where the agent worked. Fetch it under its new name, then push it.

```sh
git fetch <path of that checkout> <branch of the run>:refs/heads/<project>/<route>/<date>
git push -u origin <project>/<route>/<date>
```

Then, on `main`, add a row to the table and a folder `inputs/<project>-<route>-<date>/` with the prompt, the settings and each input file that the run does not contain. Put checks that were made after the run into `notes/<project>-<route>-<date>.md`.
