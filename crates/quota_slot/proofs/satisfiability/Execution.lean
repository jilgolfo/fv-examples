import crates.shared_proof_support.satisfiability.Core
import «quota_slot-0.0.0».Extracted

open Lampe
namespace Ledger.quota_slot
set_option maxRecDepth 30000
set_option maxHeartbeats 6000000

def R (a b : U 32) : Prop :=
  Accept «quota_slot-0.0.0».env («quota_slot-0.0.0::main».call h![] h![a,b]) ()

theorem run (a b : U 32) : R a b ↔ b ≠ 0 ∧ b ≤ a := by
  unfold R
  have wp (Q : Post .unit) :
      Omni p «quota_slot-0.0.0».env ∅ («quota_slot-0.0.0::main».call h![] h![a,b]) Q ↔
      ((b ≠ 0 ∧ b ≤ a → Q (some (∅,()))) ∧ (¬ (b ≠ 0 ∧ b ≤ a) → Q none)) := by
    apply Iff.trans (declStep «quota_slot-0.0.0::main» h![] (by rfl))
    repeat' executeStep
    all_goals try simp only [decide_eq_true_eq] at *
    all_goals tauto
  simpa only [and_true, true_and] using deterministic (t := .unit) (()) (b ≠ 0 ∧ b ≤ a) wp ()
end Ledger.quota_slot
