import crates.price_band.proofs.property_1.Execution
import crates.price_band.proofs.property_5.theorem_5

open Lampe
namespace Price

variable (p : Lampe.Prime) (r a k v d m s : U 32)

/-- price_band P-shared.1 · soundness · All price requirements.
For every ABI tuple (reference, basis points, tick, price, width, remainder, steps), the claim is $`R\Rightarrow S`$.
R is successful unit return and S uses the exact intended bounds.
The full conjunction would require positive tick on the accepted zero case. -/
theorem sound : ¬ (∀ r a k v d m s, R p r a k v d m s → S r a k v d m s) := by
  intro h
  exact positive p fun _ _ _ _ _ _ _ hr => (h _ _ _ _ _ _ _ hr).2.2.2.2.2.1

end Price
