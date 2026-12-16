import «bid_range-0.0.0».Extracted.Main
import crates.shared_proof_support.satisfiability.Steps

open Lampe OrderBand
namespace Bid

abbrev X := U 64 × U 64
abbrev W := U 64

def R (p : Prime) (x : X) (w : W) : Prop :=
  ∃ z, Run «bid_range-0.0.0».Main.env (∅ : State p) z
    («bid_range-0.0.0::main».call h![] h![x.1, x.2, w])

set_option maxHeartbeats 3000000 in
theorem sample (p : Prime) : R p (100, 200) 150 := by
  refine ⟨∅, ?_⟩
  unfold Run
  apply Omni.callDecl («fn» := «bid_range-0.0.0::main».fn)
    rfl (List.Mem.head _) rfl rfl rfl
  refine (seqStep uLeqStep).mpr ⟨by decide, ?_⟩
  refine (seqStep assertStep).mpr ⟨by decide, ?_⟩
  refine (seqStep uLtStep).mpr ⟨by decide, ?_⟩
  refine (seqStep assertStep).mpr ⟨by decide, ?_⟩
  exact Omni.skip rfl

end Bid
