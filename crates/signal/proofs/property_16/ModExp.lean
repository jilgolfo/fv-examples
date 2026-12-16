import crates.signal.proofs.property_16.Pratt

/-! Bounded modular exponentiation for checking the generator and its order. -/
namespace RLN.Signal.Pratt

def loop (n : Nat) : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, acc => acc % n
  | fuel+1, a, b, acc =>
    if b = 0 then acc % n
    else loop n fuel (a*a % n) (b/2) (acc * a^(b%2) % n)

theorem loop_correct (n fuel a b acc : Nat) (h : b < 2 ^ fuel) :
    loop n fuel a b acc = acc * a ^ b % n := by
  induction fuel generalizing a b acc with
  | zero =>
    have : b = 0 := by simpa using h
    simp [loop, this]
  | succ fuel ih =>
    rw [loop]
    split
    · rename_i e; simp [e]
    have lt : b/2 < 2^fuel := Nat.div_lt_of_lt_mul (by rwa [Nat.pow_succ, Nat.mul_comm] at h)
    have e : a^(b%2) * (a*a)^(b/2) = a^b := by
      rw [← Nat.pow_two, ← Nat.pow_mul, ← Nat.pow_add, Nat.mod_add_div]
    rw [ih _ _ _ lt, Nat.mod_mul_mod, ← Nat.mul_mod_mod,
      ← Nat.pow_mod (a*a), Nat.mul_mod_mod, Nat.mul_assoc, e]

def powMod (n a b : Nat) : Nat := loop n 256 a b 1

theorem powMod_correct (n a b : Nat) (h : b < 2^256) :
    powMod n a b = a ^ b % n := by
  rw [powMod, loop_correct _ _ _ _ _ h, Nat.one_mul]

def generator (n a : Nat) (qs : List Nat) : Bool :=
  decide (1 < n) && decide (n < 2^256) && qs.prod == n-1 &&
  powMod n a (n-1) == 1 && qs.all (fun q => powMod n a ((n-1)/q) != 1)

theorem certify (n a : Nat) (qs : List Nat) (hs : ∀ q ∈ qs, Units q)
    (test : generator n a qs) : Units n := by
  simp only [generator, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq,
    List.all_eq_true, bne_iff_ne] at test
  obtain ⟨⟨⟨⟨hn,hb⟩,hp⟩,top⟩,check⟩ := test
  rw [powMod_correct _ _ _ (by omega)] at top
  apply powers_cover hn top
  have t : ∀ q ∈ qs, a ^ ((n-1)/q) % n ≠ 1 := by
    intro q hq
    have le := Nat.div_le_self (n-1) q
    rw [← powMod_correct n a _ (by omega)]
    exact check q hq
  exact fun _ h h' => exact_order hn qs hs hp top t h h'

theorem cons {q : Nat} {xs : List Nat} (h : Units q) (hs : ∀ j ∈ xs, Units j) :
    ∀ j ∈ q :: xs, Units j := by
  intro j hj
  rcases List.mem_cons.mp hj with rfl | mem
  · exact h
  · exact hs j mem

theorem nil : ∀ j ∈ ([] : List Nat), Units j := by simp

end RLN.Signal.Pratt
