import crates.bid_range.proofs.property_1.Lookup
open Lampe OrderBand
namespace Bid
variable (p : Lampe.Prime) (f c b : U 64)

theorem run (final : State p) :
    Omni p «bid_range-0.0.0».env (∅ : State p)
      («bid_range-0.0.0::main».call h![] h![f,c,b]) (fun z => z = some (final, ())) ↔
    f ≤ b ∧ b < c ∧ (∅ : State p) = final := by
  rw [lookup]
  reduceBody
  simp

theorem accepted : R p f c b ↔ f ≤ b ∧ b < c := by
  simp [R, run]

def S : Prop := f < b ∧ b < c

theorem honest : S 100 200 150 := by
  unfold S
  decide

end Bid
