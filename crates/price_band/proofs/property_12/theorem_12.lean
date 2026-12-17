import crates.price_band.proofs.property_1.Execution
import crates.price_band.proofs.property_8.theorem_8
import crates.price_band.proofs.property_9.theorem_9
import crates.price_band.proofs.property_10.theorem_10
import crates.price_band.proofs.property_11.theorem_11

open Lampe
namespace Price

variable (p : Lampe.Prime) (r a k v d m s : U 32)

theorem refused : ¬ R p 101 100 1 102 1 100 102 := by
  rw [accepted]
  decide

theorem exactDomain (h : S r a k v d m s) :
    R p r a k v d m s ↔ v.toNat < r.toNat + d.toNat := by
  rw [accepted]
  obtain ⟨⟨eq, rest⟩, safe, low⟩ := lowerGuards r a k v d m s h
  constructor
  · exact fun g => g.2.2.2.2.2.1
  · intro high
    exact ⟨limitGuard r a k v d m s h, rest, eq, safe, low, high, gridGuard r a k v d m s h⟩

/-- price_band Q-shared.1 · completeness · Accept every valid order.
For every ABI tuple (reference, basis points, tick, price, width, remainder, steps), the claim is $`S\Rightarrow R`$.
R is successful unit return and S uses the exact intended bounds.
Invert any proposed execution at the fractional example. Conversely,
the extra upper comparison suffices for every intended assignment. -/
theorem complete : ¬ (∀ r a k v d m s, S r a k v d m s → R p r a k v d m s) := by
  intro h
  exact refused p (h _ _ _ _ _ _ _ fractional)

end Price
