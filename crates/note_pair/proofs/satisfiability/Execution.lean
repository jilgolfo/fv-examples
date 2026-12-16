import crates.shared_proof_support.satisfiability.Core
import «note_pair-0.0.0».Extracted

open Lampe
namespace Ledger.note_pair
set_option maxRecDepth 30000
set_option maxHeartbeats 6000000

def R (a b : U 64) (c : F) : Prop :=
  Accept «note_pair-0.0.0».env («note_pair-0.0.0::main».call h![] h![a,b,c]) ()

theorem run (a b : U 64) (c : F) : R a b c ↔ a < b ∧ (a.toNat : F) + b.toNat = c := by
  unfold R
  have wp (Q : Post .unit) :
      Omni p «note_pair-0.0.0».env ∅ («note_pair-0.0.0::main».call h![] h![a,b,c]) Q ↔
      ((a < b ∧ (a.toNat : F) + b.toNat = c → Q (some (∅,()))) ∧ (¬ (a < b ∧ (a.toNat : F) + b.toNat = c) → Q none)) := by
    apply Iff.trans (declStep «note_pair-0.0.0::main» h![] (by rfl))
    repeat' executeStep
    all_goals try simp only [decide_eq_true_eq] at *
    all_goals tauto
  simpa only [and_true, true_and] using deterministic (t := .unit) (()) (a < b ∧ (a.toNat : F) + b.toNat = c) wp ()
end Ledger.note_pair
