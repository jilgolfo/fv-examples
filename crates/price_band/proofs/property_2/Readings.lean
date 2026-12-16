import crates.price_band.proofs.property_7.theorem_7
namespace Price

/-- Only the price is fixed. Other helper values may represent the ideal price. -/
def Flexible (x : X) (w : W) := ∃ v, priceN v = priceN w ∧ S x v

theorem unrelatedRejected (p : Lampe.Prime) :
    Flexible (10000,100,5) (10050,99,0,2010) ∧ ¬ R p (10000,100,5) (10050,99,0,2010) := by
  refine ⟨⟨(10050,100,0,2010), rfl, sampleIdeal⟩, ?_⟩
  rw [characterize]
  unfold Actual
  decide

theorem encoding (p : Lampe.Prime) (x : X) (w : W) (h : R p x w) :
    restN w < 10000 ∧ refN x * rateN x = widthN w * 10000 + restN w ∧
    priceN w = stepsN w * tickN x :=
  ⟨(division p x w h).1, (division p x w h).2, multiple p x w h⟩

end Price
