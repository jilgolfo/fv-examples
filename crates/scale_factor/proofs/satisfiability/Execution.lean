import crates.shared_proof_support.satisfiability.Core
import «scale_factor-0.0.0».Extracted

open Lampe
namespace Ledger.scale_factor
set_option maxRecDepth 30000
set_option maxHeartbeats 6000000

def R (a y : F) : Prop :=
  Accept «scale_factor-0.0.0».env («scale_factor-0.0.0::main».call h![] h![a]) y

theorem run (a y : F) : R a y ↔ y = a*a+1 := by
  unfold R
  have wp (Q : Post .field) :
      Omni p «scale_factor-0.0.0».env ∅ («scale_factor-0.0.0::main».call h![] h![a]) Q ↔
      ((True → Q (some (∅,a*a+1))) ∧ (¬ (True) → Q none)) := by
    apply Iff.trans (declStep «scale_factor-0.0.0::main» h![] (by rfl))
    repeat' executeStep
    all_goals try simp only [decide_eq_true_eq] at *
    all_goals tauto
  simpa only [and_true, true_and] using deterministic (t := .field) (a*a+1) (True) wp y
end Ledger.scale_factor
