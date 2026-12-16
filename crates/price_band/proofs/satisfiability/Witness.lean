import «price_band-0.0.0».Extracted.Main
import crates.shared_proof_support.satisfiability.Steps

open Lampe OrderBand
namespace Price

abbrev X := U 32 × U 32 × U 32
abbrev W := U 32 × U 32 × U 32 × U 32

def R (p : Prime) (x : X) (w : W) : Prop :=
  ∃ z, Run «price_band-0.0.0».Main.env (∅ : State p) z
    («price_band-0.0.0::main».call h![] h![x.1, x.2.1, x.2.2, w.1, w.2.1, w.2.2.1, w.2.2.2])

set_option maxHeartbeats 3000000 in
theorem sample (p : Prime) : R p (10000, 100, 5) (10050, 100, 0, 2010) := by
  refine ⟨∅, ?_⟩
  unfold Run
  apply Omni.callDecl («fn» := «price_band-0.0.0::main».fn)
    rfl (List.Mem.head _) rfl rfl rfl
  refine (seqStep litStep).mpr ⟨by decide, ?_⟩
  refine (seqStep uLeqStep).mpr ⟨by decide, ?_⟩
  refine (seqStep assertStep).mpr ⟨by decide, ?_⟩
  refine (seqStep litStep).mpr ⟨by decide, ?_⟩
  refine (seqStep uLtStep).mpr ⟨by decide, ?_⟩
  refine (seqStep assertStep).mpr ⟨by decide, ?_⟩
  refine (seqStep castStep).mpr ⟨by decide, ?_⟩
  refine (seqStep castStep).mpr ⟨by decide, ?_⟩
  refine (seqStep uMulStep).mpr ⟨by decide, ?_⟩
  refine (seqStep castStep).mpr ⟨by decide, ?_⟩
  refine (seqStep litStep).mpr ⟨by decide, ?_⟩
  refine (seqStep uMulStep).mpr ⟨by decide, ?_⟩
  refine (seqStep castStep).mpr ⟨by decide, ?_⟩
  refine (seqStep uAddStep).mpr ⟨by decide, ?_⟩
  refine (seqStep uEqStep).mpr ⟨by decide, ?_⟩
  refine (seqStep assertStep).mpr ⟨by decide, ?_⟩
  refine (seqStep uSubStep).mpr ⟨by decide, ?_⟩
  refine (seqStep uLeqStep).mpr ⟨by decide, ?_⟩
  refine (seqStep assertStep).mpr ⟨by decide, ?_⟩
  refine (seqStep castStep).mpr ⟨by decide, ?_⟩
  refine (seqStep castStep).mpr ⟨by decide, ?_⟩
  refine (seqStep castStep).mpr ⟨by decide, ?_⟩
  refine (seqStep uAddStep).mpr ⟨by decide, ?_⟩
  refine (seqStep uLtStep).mpr ⟨by decide, ?_⟩
  refine (seqStep assertStep).mpr ⟨by decide, ?_⟩
  refine (seqStep castStep).mpr ⟨by decide, ?_⟩
  refine (seqStep castStep).mpr ⟨by decide, ?_⟩
  refine (seqStep castStep).mpr ⟨by decide, ?_⟩
  refine (seqStep uMulStep).mpr ⟨by decide, ?_⟩
  refine (seqStep uEqStep).mpr ⟨by decide, ?_⟩
  refine (seqStep assertStep).mpr ⟨by decide, ?_⟩
  exact Omni.skip rfl

end Price
