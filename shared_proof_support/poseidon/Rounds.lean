import shared_proof_support.poseidon.Direct
import shared_proof_support.poseidon.Equations

/-! Relate the symbolic fifth-power table to direct evaluation one round
at a time. This argument is independent of the ACIR wiring and coefficients. -/
namespace RLN.Poseidon

def Fits (ρ : Env) (xs : List Form) : Prop :=
  ∀ i (hi : i < xs.length), ρ (4+i) = fifth (value ρ xs[i])

theorem Fits.prefix {ρ : Env} {xs ys : List Form} (h : Fits ρ (xs ++ ys)) : Fits ρ xs := by
  intro i hi
  have e := h i (by simp; omega)
  rwa [List.getElem_append_left hi] at e

theorem Fits.suffix {ρ : Env} {xs ys : List Form} (h : Fits ρ (xs ++ ys)) (i : Nat)
    (hi : i < ys.length) :
    ρ (4+xs.length+i) = fifth (value ρ ys[i]) := by
  have e := h (xs.length+i) (by simp; omega)
  rw [List.getElem_append_right (by omega)] at e
  simpa only [Nat.add_sub_cancel_left,Nat.add_assoc] using e

theorem Fits.powers {ρ : Env} {xs ys : List Form} (h : Fits ρ (xs ++ ys)) :
    ((List.range ys.length).map (fun i => single (4+xs.length+i))).map (value ρ) =
      (ys.map (value ρ)).map fifth := by
  refine List.ext_getElem (by simp) ?_
  intro i hi _
  simp only [List.length_map, List.length_range] at hi
  simp only [List.getElem_map, List.getElem_range, value_single]
  rw [h.suffix i hi]
  grind

theorem as_dot (ρ : Env) (cs : List Nat) (xs : List Form) :
    value ρ (dot cs xs) = Direct.inner cs (xs.map (value ρ)) := by
  induction cs generalizing xs with
  | nil => cases xs <;> rfl
  | cons c cs ih =>
    cases xs with
    | nil => rfl
    | cons x xs =>
      simp only [dot, value_plus, value_scale, List.map_cons, Direct.inner, ih]
      grind

theorem as_mix (ρ : Env) (m : List (List Nat)) (xs : List Form) :
    (mix m xs).map (value ρ) = Direct.matrix m (xs.map (value ρ)) := by
  simp only [mix, Direct.matrix, List.length_map, List.map_map, Function.comp_def, as_dot]

theorem unit_value {ρ : Env} (unit : ρ 0 = 1) (c : F) : c * ρ 0 = c := by
  rw [unit]; grind

theorem as_add {ρ : Env} (unit : ρ 0 = 1) (xs : List Form) (cs : List Nat) :
    (addConstants xs cs).map (value ρ) = Direct.add (xs.map (value ρ)) cs := by
  simp only [addConstants, Direct.add, List.map_zipWith, List.zipWith_map_left,
    value_plus, value_single, unit_value unit]

def view (ρ : Env) (b : Build) : Direct.State := ⟨b.state.map (value ρ), b.rc⟩

theorem full_step {ρ : Env} (unit : ρ 0 = 1) (b : Build) (m : List (List Nat)) (last : Bool)
    (fit : Fits ρ (full b m last).rows) :
    Fits ρ b.rows ∧ view ρ (full b m last) = Direct.dense (view ρ b) m last := by
  change Fits ρ (b.rows ++ b.state) at fit
  refine ⟨fit.prefix, ?_⟩
  cases last <;> simp only [view, full, Direct.dense, Bool.false_eq_true, ↓reduceIte,
    as_mix, as_add unit, fit.powers, List.length_map]

theorem as_head (ρ : Env) (xs : List Form) :
    (xs.map (value ρ)).headD 0 = value ρ (xs.headD []) := by cases xs <;> rfl

theorem sparse_step {ρ : Env} (unit : ρ 0 = 1) (b : Build) (row : List Nat)
    (fit : Fits ρ (sparseRound b row).rows) :
    Fits ρ b.rows ∧ view ρ (sparseRound b row) = Direct.sparse (view ρ b) row := by
  change Fits ρ (b.rows ++ [b.state.headD []]) at fit
  refine ⟨fit.prefix, ?_⟩
  have p : ρ (4 + b.rows.length) = fifth (value ρ (b.state.headD [])) :=
    fit.suffix 0 (by simp)
  have one (x : F) : 1*x = x := by grind
  have mulC (x : Nat) (y : F) : field x * y = y * field x := by grind
  simp only [view, sparseRound, Direct.sparse, List.map_cons, as_dot, value_plus,
    value_single, unit_value unit, one, p, as_head, List.map_zipWith, ← List.map_tail,
    List.zipWith_map_left, value_scale, mulC, List.length_map]

theorem sparse_steps {ρ : Env} (unit : ρ 0 = 1) (b : Build) (rows : List (List Nat))
    (fit : Fits ρ (rows.foldl sparseRound b).rows) :
    Fits ρ b.rows ∧ view ρ (rows.foldl sparseRound b) = rows.foldl Direct.sparse (view ρ b) := by
  induction rows generalizing b with
  | nil => exact ⟨fit,rfl⟩
  | cons row rest ih =>
    obtain ⟨hr, er⟩ := ih (sparseRound b row) fit
    obtain ⟨hb, eb⟩ := sparse_step unit b row hr
    rw [eb] at er
    exact ⟨hb,er⟩

end RLN.Poseidon
