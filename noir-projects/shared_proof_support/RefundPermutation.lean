import shared_proof_support.RefundHashes

namespace Oxide.RefundPermutation
open Acir AcirLib Oxide.RefundHashes
open BlackBox.Poseidon2 (State externalMatrix internalMatrix fullRound partialRound roundConstants)
local instance : NeZero p := ⟨by decide⟩

private def Canonical (s : State) := s.a < p ∧ s.b < p ∧ s.c < p ∧ s.d < p

private theorem externalCanonical (s : State) : Canonical (externalMatrix s) :=
  ⟨Nat.mod_lt _ p_pos, Nat.mod_lt _ p_pos, Nat.mod_lt _ p_pos, Nat.mod_lt _ p_pos⟩

private theorem internalCanonical (s : State) : Canonical (internalMatrix s) :=
  ⟨Nat.mod_lt _ p_pos, Nat.mod_lt _ p_pos, Nat.mod_lt _ p_pos, Nat.mod_lt _ p_pos⟩

private theorem fullCanonical (s : State) (hs : Canonical s) (cs : List Nat) :
    Canonical (fullRound s cs) := by
  unfold fullRound
  split
  · exact externalCanonical _
  · exact hs

private theorem partialCanonical (s : State) (hs : Canonical s) (cs : List Nat) :
    Canonical (partialRound s cs) := by
  cases cs
  · exact hs
  · exact internalCanonical _

private theorem foldCanonical (round : State → List Nat → State)
    (step : ∀ s, Canonical s → ∀ cs, Canonical (round s cs)) (rows : List (List Nat)) :
    ∀ s, Canonical s → Canonical (rows.foldl round s) := by
  induction rows with
  | nil => exact fun _ h => h
  | cons cs rest ih => exact fun s h => ih _ (step s h cs)

/-- All four output lanes of the specified permutation can be assigned as field elements. -/
theorem permutation_available (a b c d : Nat) :
    ∃ x y z u : Fin p, [x.val,y.val,z.val,u.val] = BlackBox.Poseidon2.permute [a,b,c,d] := by
  let first := externalMatrix ⟨a % p,b % p,c % p,d % p⟩
  let front := (roundConstants.take 4).foldl fullRound first
  let middle := ((roundConstants.drop 4).take 56).foldl partialRound front
  let final := (roundConstants.drop 60).foldl fullRound middle
  have bound : Canonical final :=
    foldCanonical _ fullCanonical _ _ (foldCanonical _ partialCanonical _ _
      (foldCanonical _ fullCanonical _ _ (externalCanonical _)))
  exact ⟨⟨final.a,bound.1⟩, ⟨final.b,bound.2.1⟩, ⟨final.c,bound.2.2.1⟩, ⟨final.d,bound.2.2.2⟩, rfl⟩

end Oxide.RefundPermutation
