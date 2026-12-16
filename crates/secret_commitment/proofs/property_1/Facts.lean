import crates.secret_commitment.proofs.satisfiability.theorem

open Lampe
namespace Ledger.secret_commitment
set_option maxHeartbeats 1500000

def S (a y : Bytes) := y = hash32 a
def S₂ (a y b z : Bytes) := S a y ∧ S b z ∧ (a ≠ b → y ≠ z)
def R₂ (a y b z : Bytes) := R a y ∧ R b z

theorem binding (a y b z : Bytes) (h : R₂ a y b z) : S a y ∧ S b z :=
  ⟨(run a y).mp h.1,(run b z).mp h.2⟩

theorem residual :
    (∀ a y b z, R₂ a y b z → (a ≠ b → y ≠ z)) ↔ Function.Injective hash32 := by
  constructor
  · intro h a b eq
    by_contra hn
    exact h a _ b _ ⟨(run a _).mpr rfl,(run b _).mpr rfl⟩ hn eq
  · rintro h a y b z hr hn he
    obtain ⟨hy,hz⟩ := binding a y b z hr
    exact hn (h (hy.symm.trans (he.trans hz)))

end Ledger.secret_commitment
