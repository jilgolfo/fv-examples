import crates.signal.proofs.property_8.Wiring

/-! A linear pass over the active wire list. A bit set tracks previously
seen wires. This avoids comparing each pair in every repeated call. -/
namespace RLN.Signal

def distinct (used : Nat) : List Nat → Bool
  | [] => true
  | w :: ws => !used.testBit w && distinct (used ||| (1 <<< w)) ws

theorem distinct_correct {used : Nat} {ws : List Nat} (h : distinct used ws) :
    ws.Nodup ∧ ∀ w ∈ ws, used.testBit w = false := by
  induction ws generalizing used with
  | nil => simp
  | cons w ws ih =>
    simp only [distinct, Bool.and_eq_true, Bool.not_eq_true'] at h
    obtain ⟨nd, prior⟩ := ih h.2
    simp only [Nat.testBit_or, Nat.shiftLeft_eq, Nat.one_mul, Nat.testBit_two_pow,
      Bool.or_eq_false_iff, decide_eq_false_iff_not] at prior
    exact ⟨List.nodup_cons.mpr ⟨fun hw => (prior w hw).2 rfl, nd⟩,
      by
        intro j hj
        rcases List.mem_cons.mp hj with rfl | hj
        · exact h.1
        · exact (prior j hj).1⟩

def layout (b : Call) (k : Nat) :=
  decide (b.names.length = b.hash.size) && distinct 0 b.names &&
  (b.names.take b.hash.arity).all (fun w => rank w ≤ k) &&
  (b.names.drop b.hash.arity).all (fun w => rank w == k + 1)

theorem layout_ok {b : Call} {k : Nat} (h : layout b k) : b.located rank k := by
  simp only [layout, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  obtain ⟨⟨⟨len, nd⟩, ins⟩, outs⟩ := h
  simp only [Call.located, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, List.mem_range]
  refine ⟨⟨len,(distinct_correct nd).1⟩,?_⟩
  intro i hi
  rw [Call.at_index _ _ (by omega)]
  split
  · have hi' : i < (b.names.take b.hash.arity).length := by rw [List.length_take]; omega
    rw [decide_eq_true_eq, ← List.getElem_take (h := hi')]
    exact ins _ (List.getElem_mem hi')
  · have hi' : i - b.hash.arity < (b.names.drop b.hash.arity).length := by
      rw [List.length_drop]; omega
    have e := outs _ (List.getElem_mem hi')
    rw [List.getElem_drop] at e
    rw [decide_eq_true_eq]
    simpa only [Nat.add_sub_of_le (by omega : b.hash.arity ≤ i)] using e

end RLN.Signal
