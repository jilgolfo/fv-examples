import Acir.Field

/-!
A self-contained generator certificate. We prove that every nonzero
representative has a multiplicative inverse. Powers of a generator up to
order n−1 are nonzero and distinct, so they cover all nonzero residues.
The prime factors used to certify its order must themselves have certificates.
-/
namespace RLN.Signal.Pratt

def Units (n : Nat) : Prop :=
  1 < n ∧ ∀ x, 0 < x → x < n → ∃ z, x*z % n = 1

theorem two : Units 2 := by
  refine ⟨by decide, ?_⟩
  intro x hx hn
  have : x = 1 := by omega
  subst x
  exact ⟨1,rfl⟩

theorem Units.coprime {q m : Nat} (h : Units q) (e : ¬ q ∣ m) : Nat.Coprime m q := by
  have lt := Nat.mod_lt m (Nat.lt_trans (by decide : 0 < 1) h.1)
  have ne : m % q ≠ 0 := fun h0 => e (Nat.dvd_of_mod_eq_zero h0)
  obtain ⟨z,hz⟩ := h.2 _ (by omega) lt
  rw [Nat.mod_mul_mod] at hz
  have g : m.gcd q ∣ 1 := by
    rw [← hz, Nat.dvd_mod_iff (Nat.gcd_dvd_right _ _)]
    exact Nat.dvd_mul_right_of_dvd (Nat.gcd_dvd_left _ _) z
  exact Nat.eq_one_of_dvd_one g

theorem factor {qs : List Nat} (hs : ∀ q ∈ qs, Units q)
    {m : Nat} (hm : 1 < m) (d : m ∣ qs.prod) : ∃ q ∈ qs, q ∣ m := by
  induction qs with
  | nil =>
    have : m = 1 := Nat.eq_one_of_dvd_one d
    omega
  | cons q qs ih =>
    rw [List.prod_cons] at d
    by_cases h : q ∣ m
    · exact ⟨q, .head _, h⟩
    · obtain ⟨r, mem, div⟩ := ih (fun r hr => hs r (.tail q hr))
        (((hs q (.head _)).coprime h).dvd_of_dvd_mul_left d)
      exact ⟨r, .tail q mem, div⟩

theorem repeat_one {a n d m : Nat} (hn : 1 < n)
    (h : a^d % n = 1) (div : d ∣ m) : a^m % n = 1 := by
  obtain ⟨k,rfl⟩ := div
  rw [Nat.pow_mul, Nat.pow_mod, h, Nat.one_pow, Nat.mod_eq_of_lt hn]

theorem gcd_one {a n : Nat} (hn : 1 < n) (i j : Nat)
    (hi : a^i % n = 1) (hj : a^j % n = 1) :
    a^(i.gcd j) % n = 1 := by
  induction i using Nat.strongRecOn generalizing j with
  | ind i ih =>
    by_cases zero : i = 0
    · subst i; simpa using hj
    rw [Nat.gcd_rec]
    apply ih (j%i) (Nat.mod_lt j (by omega)) i _ hi
    have e : a^(j%i + i*(j/i)) % n = 1 := by rw [Nat.mod_add_div]; exact hj
    rw [Nat.pow_add, ← Nat.mul_mod_mod, repeat_one hn hi (Nat.dvd_mul_right i (j/i)),
      Nat.mul_one] at e
    exact e

theorem exact_order {n a : Nat} (hn : 1 < n) (qs : List Nat)
    (hs : ∀ q ∈ qs, Units q) (factorization : qs.prod = n-1)
    (top : a^(n-1) % n = 1) (test : ∀ q ∈ qs, a^((n-1)/q) % n ≠ 1)
    {i : Nat} (pos : 0 < i) (lt : i < n-1) : a^i % n ≠ 1 := by
  intro h
  let d := i.gcd (n-1)
  have dp : 0 < d := Nat.gcd_pos_of_pos_left _ pos
  have dl : d ≤ i := Nat.gcd_le_left _ pos
  have dd : d ∣ n-1 := Nat.gcd_dvd_right _ _
  let m := (n-1)/d
  have e : m*d = n-1 := Nat.div_mul_cancel dd
  have hm : 1 < m := by
    by_cases h0 : m = 0
    · rw [h0,Nat.zero_mul] at e; omega
    by_cases h1 : m = 1
    · rw [h1,Nat.one_mul] at e; omega
    exact Nat.lt_of_le_of_ne (Nat.pos_of_ne_zero h0) (Ne.symm h1)
  have dm : m ∣ qs.prod := by rw [factorization, ← e]; exact Nat.dvd_mul_right _ _
  obtain ⟨q,mem,k,hk⟩ := factor hs hm dm
  apply test q mem
  apply repeat_one hn (gcd_one hn i (n-1) h top)
  have eq : n-1 = q*(k*d) := by rw [← Nat.mul_assoc, ← hk, e]
  have qp : 0 < q := Nat.lt_trans (by decide : 0 < 1) (hs q mem).1
  rw [Nat.div_eq_of_eq_mul_right qp eq]
  exact Nat.dvd_mul_left d k

theorem powers_cover {n a : Nat} (hn : 1 < n) (top : a^(n-1) % n = 1)
    (order : ∀ i, 0 < i → i < n-1 → a^i % n ≠ 1) : Units n := by
  let f := fun i : Nat => a^i % n
  have inv : ∀ i, i < n-1 → f i * a^(n-1-i) % n = 1 := by
    intro i hi
    unfold f
    rw [Nat.mod_mul_mod, ← Nat.pow_add, Nat.add_sub_of_le (by omega), top]
  have inject : ∀ i j, i < j → j < n-1 → f i ≠ f j := by
    intro i j ij jn eq
    have e := inv j jn
    rw [← eq] at e
    unfold f at e
    rw [Nat.mod_mul_mod, ← Nat.pow_add] at e
    exact order _ (by omega) (by omega) e
  let xs := (List.range (n-1)).map f
  have nd : xs.Nodup :=
    List.pairwise_map.mpr (List.pairwise_lt_range.imp_of_mem
      (fun {_ _} _ hj ij => inject _ _ ij (List.mem_range.mp hj)))
  have nz : 0 ∉ xs := by
    intro h
    obtain ⟨i,hi,zero⟩ := List.mem_map.mp h
    have e := inv i (List.mem_range.mp hi)
    rw [zero,Nat.zero_mul,Nat.zero_mod] at e
    contradiction
  refine ⟨hn, ?_⟩
  intro x hx xn
  by_cases mem : x ∈ xs
  · obtain ⟨i,hi,rfl⟩ := List.mem_map.mp mem
    exact ⟨_,inv i (List.mem_range.mp hi)⟩
  · have all : (x :: 0 :: xs).Nodup := by
      exact List.nodup_cons.mpr ⟨by simp [Nat.ne_of_gt hx, mem], List.nodup_cons.mpr ⟨nz, nd⟩⟩
    have sub : (x :: 0 :: xs) ⊆ List.range n := by
      intro i hi
      apply List.mem_range.mpr
      simp only [xs,List.mem_cons,List.mem_map] at hi
      rcases hi with rfl | rfl | ⟨j,_,rfl⟩
      · exact xn
      · omega
      · exact Nat.mod_lt _ (by omega)
    have bound := all.length_le_of_subset sub
    simp only [xs,List.length_cons,List.length_map,List.length_range] at bound
    omega

end RLN.Signal.Pratt
