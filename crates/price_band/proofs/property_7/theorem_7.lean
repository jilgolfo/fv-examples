import crates.price_band.proofs.property_1.theorem_1
import crates.price_band.proofs.property_2.theorem_2
import crates.price_band.proofs.property_3.theorem_3
import crates.price_band.proofs.property_4.theorem_4
import crates.price_band.proofs.property_6.theorem_6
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

/-- W-all retains both distance guarantees at their checked strengths,
the exact helper bindings, and the zero-price exception for tick. -/
theorem enforced (h : R p r a k v d m s) :
    a.toNat ≤ 10000 ∧
    (r.toNat * a.toNat = d.toNat * 10000 + m.toNat ∧ m.toNat < 10000) ∧
    10000 * r.toNat ≤ 10000 * v.toNat + r.toNat * a.toNat ∧
    10000 * v.toNat < 10000 * r.toNat + r.toNat * a.toNat ∧
    (0 < k.toNat ∨ (v.toNat = 0 ∧ 10000 * r.toNat = r.toNat * a.toNat)) ∧
    v.toNat = s.toNat * k.toNat :=
  ⟨limit p r a k v d m s h, division p r a k v d m s h, lowerBound p r a k v d m s h,
    upper p r a k v d m s h, tickBound p r a k v d m s h, grid p r a k v d m s h⟩

end Price
