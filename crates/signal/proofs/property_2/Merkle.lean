import crates.signal.proofs.property_8.Binding

/-! The initial leaf, the order of the two operands at each level, and the
last public root. All indices and both counters retain their full ABI types. -/
namespace RLN.Signal
open Acir Poseidon

theorem cancel_offset (a b : F) : a+b-b = a := by grind

theorem leaf_output {σ : Assignment} (hi : identityCall.holds σ) (hl : leafCall.holds σ) :
    σ (node 0) = leaf (readPrivate σ) := by
  have a : σ 253 = H1 (σ 0) + field offset := identityCall.output hi
  have b : σ 495 = H2 (σ 253 - field offset) (σ 1) := leafCall.output hl
  have e : σ 253 - field offset = H1 (σ 0) := by rw [a, cancel_offset]
  rw [e] at b
  exact b

theorem pair_output {σ : Assignment} {i : Nat} (h : (level i).holds σ) :
    σ (node (i+1)) = H2 (σ (left i)) (σ (right i)) := by
  have e := (level i).output h
  unfold level at e
  split at e <;> exact e

theorem branch_output {σ : Assignment} (i : Fin 16)
    (h : Choice i.val σ ∧ (level i.val).holds σ) :
    σ (node (i.val+1)) = pathStep (readPrivate σ) (σ (node i.val)) i := by
  rw [pair_output h.2, pathStep]
  change H2 _ _ = if σ (19+i.val) = 1 then H2 (σ (3+i.val)) _ else H2 _ (σ (3+i.val))
  rcases h.1.selected with ⟨eq,_,_,l,r⟩ | ⟨ne,_,_,l,r⟩
  · rw [ite_eq_left eq, l, r]
  · rw [ite_eq_right ne, l, r]

theorem path_prefix {σ : Assignment} (h : SignalChecks σ) (n : Nat) (hn : n ≤ 16) :
    σ (node n) = ((List.finRange 16).take n).foldl (pathStep (readPrivate σ)) (leaf (readPrivate σ)) := by
  induction n with
  | zero => exact leaf_output h.1 h.2.1
  | succ n ih =>
    have hlt : n < (List.finRange 16).length := by rw [List.length_finRange]; omega
    let i : Fin 16 := ⟨n,by omega⟩
    rw [List.take_succ_eq_append_getElem hlt, List.foldl_append, ← ih (by omega),
      List.foldl_cons, List.foldl_nil, List.getElem_finRange]
    exact branch_output i (h.2.2.1 i)

theorem root_output {σ : Assignment} (h : SignalChecks σ) :
    σ 38 = pathRoot (readPrivate σ) := by
  have result := path_prefix h 16 (by decide)
  have e : (List.finRange 16).take 16 = List.finRange 16 :=
    List.take_of_length_le (by simp)
  rw [e] at result
  exact result

end RLN.Signal
