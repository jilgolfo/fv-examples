import crates.shared_proof_support.satisfiability.Core
import «order_total-0.0.0».Extracted

open Lampe
namespace Ledger.order_total
set_option maxRecDepth 30000
set_option maxHeartbeats 6000000

def R (a b : U 32) (c : U 64) : Prop :=
  Accept «order_total-0.0.0».env («order_total-0.0.0::main».call h![] h![a,b,c]) ()

theorem run (a b : U 32) (c : U 64) : R a b c ↔ (a.zeroExtend 64).toNat * (b.zeroExtend 64).toNat < 2^64 ∧ c = a.zeroExtend 64 * b.zeroExtend 64 := by
  unfold R
  have wp (Q : Post .unit) :
      Omni p «order_total-0.0.0».env ∅ («order_total-0.0.0::main».call h![] h![a,b,c]) Q ↔
      (((a.zeroExtend 64).toNat * (b.zeroExtend 64).toNat < 2^64 ∧ c = a.zeroExtend 64 * b.zeroExtend 64 → Q (some (∅,()))) ∧ (¬ ((a.zeroExtend 64).toNat * (b.zeroExtend 64).toNat < 2^64 ∧ c = a.zeroExtend 64 * b.zeroExtend 64) → Q none)) := by
    apply Iff.trans (declStep «order_total-0.0.0::main» h![] (by rfl))
    repeat' executeStep
    all_goals try simp only [decide_eq_true_eq] at *
    all_goals tauto
  simpa only [and_true, true_and] using deterministic (t := .unit) (()) ((a.zeroExtend 64).toNat * (b.zeroExtend 64).toNat < 2^64 ∧ c = a.zeroExtend 64 * b.zeroExtend 64) wp ()
end Ledger.order_total
