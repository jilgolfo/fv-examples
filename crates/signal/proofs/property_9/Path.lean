import crates.signal.proofs.property_16.Stages
import crates.signal.proofs.property_16.Units
import crates.signal.proofs.property_8.Run

/-! Witnesses for both branches and their integration with all path hashes. -/
namespace RLN.Signal
open Acir Poseidon

theorem selectable (d a b : F) : ∃ z f l g r, Test d z f ∧ Branch a b f l g r := by
  by_cases hd : d = 1
  · subst d
    refine ⟨0, 1, b, 0, a, ?_, Or.inr ⟨rfl,rfl⟩, rfl, Or.inl ⟨rfl,rfl⟩⟩
    unfold Test
    decide +kernel
  · obtain ⟨z,hz⟩ := inverse_exists (d-1) (by grind)
    refine ⟨z, 0, a, 1, b, ?_, Or.inl ⟨rfl,rfl⟩, rfl, Or.inr ⟨rfl,rfl⟩⟩
    unfold Test
    rw [hz]
    exact ⟨rfl, by grind⟩

def selectValues (i : Nat) (z f l g r : F) (w : Nat) : F :=
  match w - invWire i with
  | 0 => z
  | 1 => f
  | 3 => l
  | 4 => g
  | _ => r

theorem select_build (i : Fin 16) :
    Builds rank Admissible (2+2*i.val) (3+2*i.val) (Choice i.val) := by
  obtain ⟨hd,hb,hn,hz,hf,hl,hg,hr⟩ := path_ranks i
  constructor
  · omega
  · intro σ τ fixed ok
    unfold Choice Hint PairRead
    rw [fixed (19+i.val) (by omega), fixed (3+i.val) (by omega), fixed (node i.val) (by omega),
        fixed (invWire i.val) (by omega), fixed (flag i.val) (by omega), fixed (left i.val) (by omega),
        fixed (other i.val) (by omega), fixed (right i.val) (by omega)]
    exact ok
  · intro σ _
    obtain ⟨z,f,l,g,r,test,pair⟩ := selectable (σ (19+i.val)) (σ (node i.val)) (σ (3+i.val))
    let vals := selectValues i.val z f l g r
    let k := 2+2*i.val
    have old := retained k σ vals
    refine ⟨assign k σ vals, old, ?_⟩
    unfold Choice Hint PairRead
    have step : k+1 = 3+2*i.val := by unfold k; omega
    rw [old (19+i.val) (by omega), old (3+i.val) (by omega), old (node i.val) (by omega),
        assigned _ _ _ _ (hz.trans step.symm), assigned _ _ _ _ (hf.trans step.symm),
        assigned _ _ _ _ (hl.trans step.symm), assigned _ _ _ _ (hg.trans step.symm),
        assigned _ _ _ _ (hr.trans step.symm)]
    have diff : ∀ a : Nat, (a+246*i.val) - (493+246*i.val) = a-493 := by intro a; omega
    simp only [vals, selectValues, left, right, flag, other, invWire, diff]
    exact ⟨test,pair⟩

def PathTo (n : Nat) (σ : Assignment) : Prop :=
  ∀ i : Fin 16, i.val < n → Choice i.val σ ∧ (level i.val).holds σ

theorem path_build (n : Nat) (hn : n ≤ 16) : Builds rank Admissible 2 (2+2*n) (PathTo n) := by
  induction n with
  | zero =>
    exact ⟨Nat.le_refl _, fun _ _ _ _ i hi => by omega,
      fun σ _ => ⟨σ, fun _ _ => rfl, fun _ hi => by omega⟩⟩
  | succ n ih =>
    let i : Fin 16 := ⟨n,by omega⟩
    have step := (select_build i).join ((level n).builds (levels_located i) Admissible)
      admissible_stable
    have ext := (ih (by omega)).join step admissible_stable
    rw [show 2+2*(n+1) = 3+2*i.val+1 by dsimp [i]; omega]
    apply ext.change
    intro σ
    constructor
    · rintro ⟨prev,current⟩ j hj
      by_cases last : j.val = n
      · have : j = i := Fin.ext last
        subst j
        exact current
      · exact prev _ (by omega)
    · intro h
      exact ⟨fun j hj => h j (by omega), h i (by dsimp [i]; omega)⟩

theorem all_path_build : Builds rank Admissible 2 34 Path := by
  apply (path_build 16 (by decide)).change
  exact fun _ => ⟨fun h i => h i i.isLt, fun h i _ => h i⟩

end RLN.Signal
