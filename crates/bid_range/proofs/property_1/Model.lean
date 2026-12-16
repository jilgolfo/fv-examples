import crates.bid_range.proofs.satisfiability.Witness
import crates.shared_proof_support.Entry

open Lampe OrderBand
namespace Bid

def S (x : X) (w : W) : Prop := x.1.toNat < w.toNat ∧ w.toNat < x.2.toNat
def Actual (x : X) (w : W) : Prop := x.1.toNat ≤ w.toNat ∧ w.toNat < x.2.toNat

theorem sampleIdeal : S (100,200) 150 := by unfold S; decide

set_option maxHeartbeats 5000000
set_option maxRecDepth 8192

def bodyExpr (p : Prime) (x : X) (w : W) : Expr (Tp.denote p) .unit :=
  («bid_range-0.0.0::main».fn.body (Tp.denote p) h![]).body h![x.1, x.2, w]

theorem lookup (p : Prime) (x : X) (w : W) :
    R p x w ↔ ∃ z, Run «bid_range-0.0.0».Main.env ∅ z (bodyExpr p x w) := by
  constructor
  · rintro ⟨z,run⟩
    refine ⟨z, ?_⟩
    unfold Run at run
    cases run with
    | callDecl he mem hk hi ho body =>
      cases he
      simp only [«bid_range-0.0.0».Main.env, List.mem_singleton] at mem
      have eq := congrArg FunctionDecl.fn mem
      dsimp only at eq
      subst_vars
      exact body
    | callTrait he => cases he
    | callLambda he => cases he
  · rintro ⟨z,body⟩
    exact ⟨z, Omni.callDecl («fn» := «bid_range-0.0.0::main».fn) rfl (List.Mem.head _) rfl rfl rfl body⟩

theorem characterize (p : Prime) (x : X) (w : W) :
    R p x w ↔ Actual x w := by
  rw [lookup]
  simp only [bodyExpr, «bid_range-0.0.0::main»]
  simp only [seqStep uLeqStep, seqStep uLtStep, seqStep assertStep, skipRun]
  simp [Actual, BitVec.le_def, BitVec.lt_def]
end Bid
