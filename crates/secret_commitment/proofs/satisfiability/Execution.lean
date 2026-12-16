import crates.shared_proof_support.satisfiability.Core
import «secret_commitment-0.0.0».Extracted

open Lampe
namespace Ledger.secret_commitment
set_option maxRecDepth 30000
set_option maxHeartbeats 6000000

def R (a y : Bytes) : Prop :=
  Accept «secret_commitment-0.0.0».env («secret_commitment-0.0.0::main».call h![] h![a]) y

theorem run (a y : Bytes) : R a y ↔ y = hash32 a := by
  unfold R
  have wp (Q : Post (.array (.u 8) 32)) :
      Omni p «secret_commitment-0.0.0».env ∅ («secret_commitment-0.0.0::main».call h![] h![a]) Q ↔
      ((True → Q (some (∅,hash32 a))) ∧ (¬ (True) → Q none)) := by
    apply Iff.trans (declStep «secret_commitment-0.0.0::main» h![] (by rfl))
    repeat' executeStep
    apply Iff.trans (declStep «std-1.0.0-beta.14::hash::blake3» h![(32 : U 32)] (by rfl))
    repeat' first | executeStep | apply Iff.trans modeStep | apply Iff.trans falseStep | apply Iff.trans hashStep
    all_goals try simp only [decide_eq_true_eq] at *
    all_goals tauto
  simpa only [and_true, true_and] using deterministic (t := (.array (.u 8) 32)) (hash32 a) (True) wp y
end Ledger.secret_commitment
