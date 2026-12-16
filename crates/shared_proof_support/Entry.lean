import crates.shared_proof_support.satisfiability.Steps
open Lampe
namespace OrderBand
variable {p : Prime}

theorem skipRun {s z : State p} {Γ : Env} : Run Γ s z .skip ↔ s = z := by
  unfold Run
  constructor
  · intro h
    cases h with
    | skip eq => simpa using eq
  · rintro rfl
    exact .skip rfl
end OrderBand
