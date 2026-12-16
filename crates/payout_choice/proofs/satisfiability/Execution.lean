import crates.shared_proof_support.satisfiability.Core
import «payout_choice-0.0.0».Extracted

open Lampe
namespace Ledger.payout_choice
set_option maxRecDepth 30000
set_option maxHeartbeats 6000000

def R (a b d c : F) : Prop :=
  Accept «payout_choice-0.0.0».env («payout_choice-0.0.0::main».call h![] h![a,b,d,c]) ()

theorem run (a b d c : F) : R a b d c ↔ c = a + d * (b - a) := by
  unfold R
  have wp (Q : Post .unit) :
      Omni p «payout_choice-0.0.0».env ∅ («payout_choice-0.0.0::main».call h![] h![a,b,d,c]) Q ↔
      ((c = a + d * (b - a) → Q (some (∅,()))) ∧ (¬ (c = a + d * (b - a)) → Q none)) := by
    apply Iff.trans (declStep «payout_choice-0.0.0::main» h![] (by rfl))
    repeat' executeStep
    all_goals try simp only [decide_eq_true_eq] at *
    all_goals tauto
  simpa only [and_true, true_and] using deterministic (t := .unit) (()) (c = a + d * (b - a)) wp ()
end Ledger.payout_choice
