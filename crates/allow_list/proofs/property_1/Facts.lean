import crates.allow_list.proofs.satisfiability.theorem

open Lampe
namespace Ledger.allow_list

def S (a : Words) (b : F) := ∃ i : Fin 4, a.get i = b

/-- Separate model of the three source iterations. Extraction replaces the
unconstrained helper by fresh. This comparison checks the model only. -/
def search (a : Words) (b : F) : Fin 4 :=
  if a.get 2 = b then 2 else if a.get 1 = b then 1 else 0

def sample : Words := ⟨[11,22,33,44],rfl⟩

theorem fourth : R sample 44 ∧ sample.get (search sample 44) ≠ 44 := by
  refine ⟨(run _ _).mpr ⟨3,rfl⟩,?_⟩
  unfold sample search
  decide
end Ledger.allow_list
