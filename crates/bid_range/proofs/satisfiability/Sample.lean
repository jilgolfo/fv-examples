import «bid_range-0.0.0»
import shared_proof_support.satisfiability.Steps

open Lampe
namespace Bid

def R (p : Lampe.Prime) (floor cap bid : U 64) : Prop :=
  ∃ final : State p, Omni p «bid_range-0.0.0».env (∅ : State p)
    («bid_range-0.0.0::main».call h![] h![floor, cap, bid])
    (fun r => r = some (final, ()))

set_option maxHeartbeats 4000000 in
theorem sample (p : Lampe.Prime) : R p 100 200 150 := by
  refine ⟨∅, ?_⟩
  apply Omni.callDecl («fn» := «bid_range-0.0.0::main».fn) rfl (List.Mem.head _) rfl rfl rfl
  iterate 2
    apply OrderBand.chain
    · apply Omni.callBuiltin
      apply Builtin.genericPureOmni.ok (a := 64)
      · rfl
      · exact True.intro
    apply OrderBand.chain
    · apply Omni.callBuiltin
      apply Builtin.genericPureOmni.ok (a := ()) <;> rfl
  apply Omni.skip
  rfl

end Bid
