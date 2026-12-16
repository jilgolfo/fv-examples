import crates.shared_proof_support.satisfiability.Core
import «pool_fee-0.0.0».Extracted

open Lampe
namespace Ledger.pool_fee
set_option maxRecDepth 30000
set_option maxHeartbeats 6000000

def R (a b c d : U 64) : Prop :=
  Accept «pool_fee-0.0.0».env («pool_fee-0.0.0::main».call h![] h![a,b,c,d]) ()

theorem run (a b c d : U 64) : R a b c d ↔ b ≤ 10000 ∧ d < 10000 ∧ (a.toNat : F) * b.toNat = (c.toNat : F) * 10000 + d.toNat := by
  unfold R
  have wp (Q : Post .unit) :
      Omni p «pool_fee-0.0.0».env ∅ («pool_fee-0.0.0::main».call h![] h![a,b,c,d]) Q ↔
      ((b ≤ 10000 ∧ d < 10000 ∧ (a.toNat : F) * b.toNat = (c.toNat : F) * 10000 + d.toNat → Q (some (∅,()))) ∧ (¬ (b ≤ 10000 ∧ d < 10000 ∧ (a.toNat : F) * b.toNat = (c.toNat : F) * 10000 + d.toNat) → Q none)) := by
    apply Iff.trans (declStep «pool_fee-0.0.0::main» h![] (by rfl))
    repeat' executeStep
    all_goals try simp only [decide_eq_true_eq] at *
    all_goals tauto
  simpa only [and_true, true_and] using deterministic (t := .unit) (()) (b ≤ 10000 ∧ d < 10000 ∧ (a.toNat : F) * b.toNat = (c.toNat : F) * 10000 + d.toNat) wp ()
end Ledger.pool_fee
