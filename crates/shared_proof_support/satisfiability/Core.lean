import Lampe

open Lampe
namespace Ledger
abbrev p := Crypto.Bn254.prime
abbrev F := Fp p
abbrev E := Expr (Tp.denote p)
abbrev Post (t : Tp) := Option (State p × Tp.denote p t) → Prop

variable {g : Env} {s : State p} {t u : Tp} {Q : Post t}

/-- A finite derivation exists and no valid postcondition can exclude this success.
The exact postcondition calculations below account for failures and all hint choices. -/
def Returns (g : Env) (s : State p) (e : E t) (s' : State p) (v : Tp.denote p t) :=
  Omni p g s e (fun _ => True) ∧ ∀ Q, Omni p g s e Q → Q (some (s', v))

def Accept (g : Env) (e : E t) (v : Tp.denote p t) := ∃ s', Returns g ∅ e s' v

theorem seqStep {e : E u} {b : Tp.denote p u → E t} :
    Omni p g s (.letIn e b) Q ↔ Omni p g s e (fun r => match r with
      | none => Q none
      | some (s', x) => Omni p g s' (b x) Q) := by
  constructor
  · intro h
    cases h with
    | letIn first cont fail =>
      apply first.consequence
      rintro (_|⟨st,x⟩) h
      · exact fail h
      · exact cont x st h
  · intro h
    exact .letIn h (fun _ _ h => h) (fun h => h)

theorem invert {ts : List Tp} {args : HList (Tp.denote p) ts}
    {ks : List Kind} {gs : HList Kind.denote ks} {nm : Ident}
    (h : Omni p g s (.call ts t (.decl nm ks gs) args) Q) :
    ∃ (f : Lampe.Function) (_ : FunctionDecl.mk nm f ∈ g.functions)
      (hk : f.generics = ks) (hi : (f.body (Tp.denote p) (hk ▸ gs)).argTps = ts)
      (ho : (f.body (Tp.denote p) (hk ▸ gs)).outTp = t),
      Omni p g s (ho ▸ (f.body (Tp.denote p) (hk ▸ gs)).body (hi ▸ args)) Q := by
  cases h with
  | callLambda he => cases he
  | callTrait he => cases he
  | callDecl he hm hk hi ho hb =>
    cases he
    exact ⟨_,hm,hk,hi,ho,hb⟩

theorem declStep (d : FunctionDecl) (gs : HList Kind.denote d.fn.generics)
    {args : HList (Tp.denote p) (d.fn.body (Tp.denote p) gs).argTps}
    {Q : Post (d.fn.body (Tp.denote p) gs).outTp}
    (unique : g.functions.filter (fun f => f.name == d.name) = [d]) :
    Omni p g s (d.call gs args) Q ↔
    Omni p g s ((d.fn.body (Tp.denote p) gs).body args) Q := by
  have mem : d ∈ g.functions := (List.mem_filter.mp (unique.symm ▸ List.mem_singleton_self d : d ∈ g.functions.filter (fun f => f.name == d.name))).1
  rcases d with ⟨nm, f⟩
  rcases s with ⟨vh,cl⟩
  constructor
  · intro h
    obtain ⟨f',hm,hk,hi,ho,hb⟩ := invert h
    have hh : FunctionDecl.mk nm f' ∈ g.functions.filter (fun d => d.name == nm) :=
      List.mem_filter.mpr ⟨hm, beq_self_eq_true _⟩
    rw [unique, List.mem_singleton] at hh
    cases hh
    exact hb
  · exact .callDecl («fn» := f) rfl mem rfl rfl rfl

theorem addF {Q : Post .field} {x y : F} :
    Omni p g s (.callBuiltin [.field,.field] .field .fAdd h![x,y]) Q ↔ Q (some (s,x+y)) := by
  constructor
  · intro h
    cases h with
    | callBuiltin hb =>
      cases hb with
      | ok _ hq => exact hq
      | err hn => exact False.elim (hn trivial)
  · intro h
    exact .callBuiltin (.ok (a := ()) trivial h)

theorem varStep {x : Tp.denote p t} : Omni p g s (.var x) Q ↔ Q (some (s,x)) := by
  constructor
  · intro h; cases h; assumption
  · exact .var

theorem skipStep {Q : Post .unit} : Omni p g s .skip Q ↔ Q (some (s,())) := by
  constructor
  · intro h; cases h; assumption
  · exact .skip

theorem fnStep {ts : List Tp} {r : FuncRef ts t} {Q : Post (.fn ts t)} :
    Omni p g s (.fn ts t r) Q ↔ Q (some (s,r)) := by
  constructor
  · intro h; cases h; assumption
  · exact .fn

theorem litStep {w : Nat} {n : Int} {Q : Post (.u w)} :
    Omni p g s (.litNum (.u w) n) Q ↔ Q (some (s,(↑n : U w))) := by
  constructor
  · intro h; cases h; assumption
  · exact .litU

theorem fieldStep {n : Int} {Q : Post .field} :
    Omni p g s (.litNum .field n) Q ↔ Q (some (s,(↑n : F))) := by
  constructor
  · intro h; cases h; assumption
  · exact .litField

theorem castStep {x : Tp.denote p u} [Builtin.CastTp u t] :
    Omni p g s (.callBuiltin [u] t .cast h![x]) Q ↔ Q (some (s,Builtin.CastTp.cast x)) := by
  constructor
  · intro h
    cases h with
    | callBuiltin hb => exact (Builtin.castOmni_inv hb).choose_spec
  · intro h
    exact .callBuiltin (.ok h)

theorem assertStep {x : Bool} {Q : Post .unit} :
    Omni p g s (.callBuiltin [.bool] .unit .assert h![x]) Q ↔
      if x then Q (some (s,())) else Q none := by
  cases x <;> constructor
  · intro h; cases h with
    | callBuiltin hb => cases hb with
      | ok h => cases h
      | err _ h => exact h
  · intro h; exact .callBuiltin (.err (a := ()) (by intro h; cases h) h)
  · intro h; cases h with
    | callBuiltin hb => cases hb with
      | ok _ h => exact h
      | err h => exact (h rfl).elim
  · intro h; exact .callBuiltin (.ok (a := ()) rfl h)
-- Arithmetic rules
theorem fMulStep {Q : Post .field} {x y : F} :
    Omni p g s (.callBuiltin [.field,.field] .field .fMul h![x,y]) Q ↔ Q (some (s,x * y)) := by
  constructor
  · intro h
    cases h with
    | callBuiltin hb =>
      cases hb with
      | ok _ hq => exact hq
      | err hn => exact False.elim (hn trivial)
  · intro h
    exact .callBuiltin (.ok (a := ()) trivial h)

theorem fSubStep {Q : Post .field} {x y : F} :
    Omni p g s (.callBuiltin [.field,.field] .field .fSub h![x,y]) Q ↔ Q (some (s,x - y)) := by
  constructor
  · intro h
    cases h with
    | callBuiltin hb =>
      cases hb with
      | ok _ hq => exact hq
      | err hn => exact False.elim (hn trivial)
  · intro h
    exact .callBuiltin (.ok (a := ()) trivial h)

theorem fEqStep {Q : Post .bool} {x y : F} :
    Omni p g s (.callBuiltin [.field,.field] .bool .fEq h![x,y]) Q ↔ Q (some (s,decide (x = y))) := by
  constructor
  · intro h
    cases h with
    | callBuiltin hb =>
      cases hb with
      | ok _ hq => exact hq
      | err hn => exact False.elim (hn trivial)
  · intro h
    exact .callBuiltin (.ok (a := ()) trivial h)

theorem uLtStep {w : Nat} {Q : Post .bool} {x y : U w} :
    Omni p g s (.callBuiltin [(.u w),(.u w)] .bool .uLt h![x,y]) Q ↔ Q (some (s,decide (x < y))) := by
  constructor
  · intro h
    cases h with
    | callBuiltin hb =>
      cases hb with
      | ok _ hq => exact hq
      | err hn => exact False.elim (hn trivial)
  · intro h
    exact .callBuiltin (.ok (a := w) trivial h)

theorem uLeqStep {w : Nat} {Q : Post .bool} {x y : U w} :
    Omni p g s (.callBuiltin [(.u w),(.u w)] .bool .uLeq h![x,y]) Q ↔ Q (some (s,decide (x ≤ y))) := by
  constructor
  · intro h
    cases h with
    | callBuiltin hb =>
      cases hb with
      | ok _ hq => exact hq
      | err hn => exact False.elim (hn trivial)
  · intro h
    exact .callBuiltin (.ok (a := w) trivial h)

theorem uEqStep {w : Nat} {Q : Post .bool} {x y : U w} :
    Omni p g s (.callBuiltin [(.u w),(.u w)] .bool .uEq h![x,y]) Q ↔ Q (some (s,decide (x = y))) := by
  constructor
  · intro h
    cases h with
    | callBuiltin hb =>
      cases hb with
      | ok _ hq => exact hq
      | err hn => exact False.elim (hn trivial)
  · intro h
    exact .callBuiltin (.ok (a := w) trivial h)

theorem uNeqStep {w : Nat} {Q : Post .bool} {x y : U w} :
    Omni p g s (.callBuiltin [(.u w),(.u w)] .bool .uNeq h![x,y]) Q ↔ Q (some (s,decide (x ≠ y))) := by
  constructor
  · intro h
    cases h with
    | callBuiltin hb =>
      cases hb with
      | ok _ hq => exact hq
      | err hn => exact False.elim (hn trivial)
  · intro h
    exact .callBuiltin (.ok (a := w) trivial h)

theorem uAddStep {w : Nat} {Q : Post (.u w)} {x y : U w} :
    Omni p g s (.callBuiltin [(.u w),(.u w)] (.u w) .uAdd h![x,y]) Q ↔
      if x.toNat + y.toNat < 2^w then Q (some (s,x + y)) else Q none := by
  by_cases hlt : x.toNat + y.toNat < 2^w <;> simp only [if_pos, hlt] <;> constructor
  · intro h
    cases h with
    | callBuiltin hb =>
      cases hb with
      | ok _ hq => exact hq
      | err hn => exact False.elim (hn hlt)
  · intro h
    exact .callBuiltin (.ok (a := w) hlt h)

  · intro h
    cases h with
    | callBuiltin hb =>
      cases hb with
      | ok ht => exact (hlt ht).elim
      | err _ hq => exact hq
  · intro h
    exact .callBuiltin (.err (a := w) hlt h)

theorem uMulStep {w : Nat} {Q : Post (.u w)} {x y : U w} :
    Omni p g s (.callBuiltin [(.u w),(.u w)] (.u w) .uMul h![x,y]) Q ↔
      if x.toNat * y.toNat < 2^w then Q (some (s,x * y)) else Q none := by
  by_cases hlt : x.toNat * y.toNat < 2^w <;> simp only [if_pos, hlt] <;> constructor
  · intro h
    cases h with
    | callBuiltin hb =>
      cases hb with
      | ok _ hq => exact hq
      | err hn => exact False.elim (hn hlt)
  · intro h
    exact .callBuiltin (.ok (a := w) hlt h)

  · intro h
    cases h with
    | callBuiltin hb =>
      cases hb with
      | ok ht => exact (hlt ht).elim
      | err _ hq => exact hq
  · intro h
    exact .callBuiltin (.err (a := w) hlt h)

theorem branch {A B C D : Prop} [Decidable D] :
    (D → (A ↔ C)) → (¬D → (B ↔ C)) → ((if D then A else B) ↔ C) := by
  intro h k
  split
  · exact h ‹_›
  · exact k ‹_›

theorem deterministic {e : E t} (v : Tp.denote p t) (G : Prop)
    (calcWP : ∀ Q : Post t, Omni p g ∅ e Q ↔
      ((G → Q (some (∅,v))) ∧ (¬ G → Q none))) (y : Tp.denote p t) :
    Accept g e y ↔ G ∧ y = v := by
  constructor
  · rintro ⟨s',_,h⟩
    have H := h (fun r => match r with
        | none => ¬ G
        | some (_,z) => G ∧ z = v)
      ((calcWP _).mpr ⟨fun h => ⟨h,rfl⟩, id⟩)
    exact H
  · rintro ⟨hg,rfl⟩
    exact ⟨∅, (calcWP _).mpr ⟨fun _ => trivial,fun _ => trivial⟩,
      fun Q h => ((calcWP Q).mp h).1 hg⟩

macro "executeStep" : tactic => `(tactic|
  first
  | apply Iff.trans seqStep
  | apply Iff.trans varStep
  | apply Iff.trans skipStep
  | apply Iff.trans litStep
  | apply Iff.trans fieldStep
  | apply Iff.trans fnStep
  | apply Iff.trans castStep
  | apply Iff.trans assertStep
  | apply Iff.trans addF
  | apply Iff.trans fMulStep
  | apply Iff.trans fSubStep
  | apply Iff.trans fEqStep
  | apply Iff.trans uEqStep
  | apply Iff.trans uLtStep
  | apply Iff.trans uLeqStep
  | apply Iff.trans uNeqStep
  | apply Iff.trans uAddStep
  | apply Iff.trans uMulStep
  | apply branch <;> intro)
end Ledger

namespace Ledger
abbrev Words := List.Vector F 4
abbrev Bytes := List.Vector (U 8) 32
abbrev hash32 (x : Bytes) : Bytes := Crypto.Blake3.blake3Hash (p := p) (N := 32) x
variable {g : Env} {s : State p}
theorem freshStep {Q : Post (.u 32)} :
    Omni p g s (.callBuiltin [] (.u 32) .fresh h![]) Q ↔ ∀ i : U 32, Q (some (s,i)) := by
  constructor
  · intro h; cases h with
    | callBuiltin hb => cases hb with | mk hq => exact hq
  · intro h; exact .callBuiltin (.mk h)

theorem pureInv {α : Type} {sgn : α → List Tp × Tp}  {desc : {r : Prime} → (a : α) → HList (Tp.denote r) (sgn a).1 → (h : Prop) × (h → Tp.denote r (sgn a).2)}
    (inj : Function.Injective sgn)
    {ts t args Q} (h : Builtin.genericPureOmni sgn desc p s.vals ts t args Q)
    (a : α) (he : sgn a = (ts,t)) :
    let xs := (show ts = (sgn a).fst from (congrArg Prod.fst he).symm) ▸ args
    (∃ h : (desc a xs).fst, Q (some (s.vals, (show (sgn a).snd = t from congrArg Prod.snd he) ▸ ((desc a xs).snd h)))) ∨
    (¬ (desc a xs).fst ∧ Q none) := by
  cases h with
  | @ok _ _ b _ _ h hq =>
    have : a = b := inj he
    subst a
    exact .inl ⟨h,hq⟩
  | @err _ _ b _ _ h hq =>
    have : a = b := inj he
    subst a
    exact .inr ⟨h,hq⟩

theorem indexInj : Function.Injective (fun (t,n) => ([Tp.array t n,Tp.u 32],t)) := by
  rintro ⟨a,b⟩ ⟨c,d⟩ h
  simp at h
  simp [h]

theorem indexStep {Q : Post .field} {xs : Words} {i : U 32} :
    Omni p g s (.callBuiltin [.array .field 4,.u 32] .field .arrayIndex h![xs,i]) Q ↔
      if h : i.toNat < 4 then Q (some (s,xs.get ⟨i.toNat,h⟩)) else Q none := by
  split <;> rename_i hlt <;> constructor
  · intro h; cases h with
    | callBuiltin hb =>
      rcases pureInv indexInj hb (Tp.field,4) rfl with ⟨_,hq⟩ | ⟨hn,_⟩
      · exact hq
      · exact (hn hlt).elim
  · intro h; exact .callBuiltin (.ok (a := (Tp.field,(4 : U 32))) hlt h)
  · intro h; cases h with
    | callBuiltin hb =>
      rcases pureInv indexInj hb (Tp.field,4) rfl with ⟨ht,_⟩ | ⟨_,hq⟩
      · exact (hlt ht).elim
      · exact hq
  · intro h; exact .callBuiltin (.err (a := (Tp.field,(4 : U 32))) hlt h)

theorem modeStep {Q : Post .bool} :
    Omni p g s (.callBuiltin [] .bool .isUnconstrained h![]) Q ↔ Q (some (s,false)) := by
  constructor
  · intro h; cases h with
    | callBuiltin hb => cases hb with
      | ok _ hq => exact hq
      | err hn => exact (hn trivial).elim
  · intro h; exact .callBuiltin (.ok (a := ()) trivial h)

theorem falseStep {t : Tp} {Q : Post t} {e f : E t} :
    Omni p g s (.ite false e f) Q ↔ Omni p g s f Q := by
  constructor
  · intro h; cases h; assumption
  · exact .iteFalse

theorem hashStep {Q : Post (.array (.u 8) 32)} {x : Bytes} :
    Omni p g s (.callBuiltin [.array (.u 8) 32] (.array (.u 8) 32) .blake3 h![x]) Q ↔
      Q (some (s,hash32 x)) := by
  constructor
  · intro h; cases h with
    | callBuiltin hb => cases hb with
      | ok _ hq => exact hq
      | err hn => exact (hn trivial).elim
  · intro h; exact .callBuiltin (.ok (a := 32) trivial h)
end Ledger
