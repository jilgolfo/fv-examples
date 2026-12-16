import shared_proof_support.poseidon.Reference

/-! Interpretation of the sparse affine arithmetic and the fifth-power table. -/
namespace RLN.Poseidon

@[simp] theorem value_single (ρ : Env) (i : Nat) (c : F) :
    value ρ (single i c) = c * ρ i := by
  simp [single, value]

theorem value_insert (ρ : Env) (i : Nat) (v : F) (b : Form) :
    value ρ (insert i v b) = v * ρ i + value ρ b := by
  induction b with
  | nil => rfl
  | cons p xs ih =>
    rcases p with ⟨j, w⟩
    simp only [insert, beq_iff_eq]
    split
    · subst j
      simp only [value]
      grind
    · split
      · rfl
      · simp only [value, ih]
        grind

@[simp] theorem value_plus (ρ : Env) (a b : Form) :
    value ρ (plus a b) = value ρ a + value ρ b := by
  induction a with
  | nil => simp [plus, value]
  | cons p xs ih =>
    rcases p with ⟨i, v⟩
    simp only [plus, value_insert, ih, value]
    grind

@[simp] theorem value_scale (ρ : Env) (c : F) (a : Form) :
    value ρ (scale c a) = c * value ρ a := by
  induction a with
  | nil => simp [scale, value]; grind
  | cons p xs ih =>
    rcases p with ⟨i, v⟩
    change value ρ ((i, c * v) :: scale c xs) = _
    simp only [value, ih]
    grind

def below (q : Nat) (a : Form) : Bool := a.all (fun e => e.1 < q)

def ordered (q : Nat) : List Form → Bool
  | [] => true
  | a :: xs => below q a && ordered (q+1) xs

theorem agree (ρ τ : Env) {q : Nat} {a : Form} (ha : below q a)
    (h : ∀ i, i < q → ρ i = τ i) : value ρ a = value τ a := by
  induction a with
  | nil => rfl
  | cons p xs ih =>
    rcases p with ⟨i, c⟩
    simp [below] at ha
    simp only [value, h i ha.1, ih (by simpa [below] using ha.2)]

theorem fill_keeps (ρ : Env) (xs : List Form) {q i : Nat} (hi : i < q) :
    fill q xs ρ i = ρ i := by
  induction xs generalizing q ρ with
  | nil => rfl
  | cons a xs ih =>
    rw [fill, ih _ (by omega : i < q+1)]
    simp [store, Nat.ne_of_lt hi]

theorem fill_correct (ρ : Env) {q : Nat} {xs : List Form} (h : ordered q xs)
    (j : Nat) (hj : j < xs.length) :
    fill q xs ρ (q+j) = fifth (value (fill q xs ρ) (xs.getD j [])) := by
  induction xs generalizing q ρ j with
  | nil => simp at hj
  | cons a xs ih =>
    simp only [ordered, Bool.and_eq_true] at h
    cases j with
    | zero =>
      have e := agree (fill q (a :: xs) ρ) ρ h.1 (fun _ hi => fill_keeps ρ _ hi)
      change fill q (a :: xs) ρ q = fifth (value (fill q (a :: xs) ρ) a)
      rw [e, fill, fill_keeps _ _ (by omega : q < q+1)]
      simp [store]
    | succ j =>
      rw [fill, show q + (j+1) = q+1+j by omega]
      exact ih _ h.2 j (by simpa using hj)

def Plan.env (P : Plan) (a b c : F) := fill 4 P.rows (inputs a b c)
def Plan.base (P : Plan) (i : Nat) := P.rows.getD i []

structure Correct (P : Plan) (ρ : Env) : Prop where
  unit : ρ 0 = 1
  power : ∀ i, i < P.rows.length → ρ (4+i) = fifth (value ρ (P.base i))

theorem Plan.correct {P : Plan} (h : ordered 4 P.rows) (a b c : F) :
    Correct P (P.env a b c) :=
  ⟨fill_keeps _ _ (by decide : 0 < 4), fill_correct _ h⟩

theorem Plan.env_input (P : Plan) (a b c : F) (i : Nat) (hi : i < 4) :
    P.env a b c i = inputs a b c i := fill_keeps _ _ hi

end RLN.Poseidon
