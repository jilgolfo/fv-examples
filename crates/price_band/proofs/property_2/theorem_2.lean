import crates.price_band.proofs.property_1.Execution

open Lampe
namespace Price

variable (p : Lampe.Prime) (r a k v d m s : U 32)

/-- price_band P2.1 · soundness · Exact division.
For every ABI tuple (reference, basis points, tick, price, width, remainder, steps), the claim is $`R\Rightarrow D`$.
R is successful unit return and S uses the exact intended bounds.
The widened equation and the strict remainder bound give Euclidean division. -/
theorem division (h : R p r a k v d m s) :
    r.toNat * a.toNat = d.toNat * 10000 + m.toNat ∧ m.toNat < 10000 := by
  obtain ⟨_, hm, he, _⟩ := (accepted p r a k v d m s).mp h
  exact ⟨he,hm⟩

end Price
