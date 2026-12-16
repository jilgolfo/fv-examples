import crates.shared_proof_support.satisfiability.Core
import «mid_price-0.0.0».Extracted

open Lampe
namespace Ledger.mid_price
set_option maxRecDepth 30000
set_option maxHeartbeats 6000000

def R (a b c : U 64) (d : Bool) : Prop :=
  Accept «mid_price-0.0.0».env («mid_price-0.0.0::main».call h![] h![a,b,c,d]) ()

theorem run (a b c : U 64) (d : Bool) : R a b c d ↔ a.toNat + b.toNat < 2^64 ∧ 2 * c.toNat < 2^64 ∧ (2*c).toNat + (if d then (1 : U 64) else 0).toNat < 2^64 ∧ a+b = 2*c + (if d then 1 else 0) := by
  unfold R
  have wp (Q : Post .unit) :
      Omni p «mid_price-0.0.0».env ∅ («mid_price-0.0.0::main».call h![] h![a,b,c,d]) Q ↔
      ((a.toNat + b.toNat < 2^64 ∧ 2 * c.toNat < 2^64 ∧ (2*c).toNat + (if d then (1 : U 64) else 0).toNat < 2^64 ∧ a+b = 2*c + (if d then 1 else 0) → Q (some (∅,()))) ∧ (¬ (a.toNat + b.toNat < 2^64 ∧ 2 * c.toNat < 2^64 ∧ (2*c).toNat + (if d then (1 : U 64) else 0).toNat < 2^64 ∧ a+b = 2*c + (if d then 1 else 0)) → Q none)) := by
    apply Iff.trans (declStep «mid_price-0.0.0::main» h![] (by rfl))
    repeat' executeStep
    all_goals try simp only [decide_eq_true_eq] at *
    all_goals tauto
  simpa only [and_true, true_and] using deterministic (t := .unit) (()) (a.toNat + b.toNat < 2^64 ∧ 2 * c.toNat < 2^64 ∧ (2*c).toNat + (if d then (1 : U 64) else 0).toNat < 2^64 ∧ a+b = 2*c + (if d then 1 else 0)) wp ()
end Ledger.mid_price
