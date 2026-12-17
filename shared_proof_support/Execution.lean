import shared_proof_support.satisfiability.Steps
open Lampe
namespace OrderBand
variable {p : Lampe.Prime} {g : Env} {s : State p} {a b : Tp}

def atom (e : Expr (Tp.denote p) a) (guard : Prop) (v : Tp.denote p a) :=
  ∀ (g : Env) (s : State p) (Q : Option (State p × Tp.denote p a) → Prop),
    ¬ Q none → (Omni p g s e Q ↔ guard ∧ Q (some (s,v)))

theorem bind {e : Expr (Tp.denote p) a} {guard v}
    (h : atom e guard v) {k : Tp.denote p a → Expr (Tp.denote p) b}
    {Q : Option (State p × Tp.denote p b) → Prop} (hn : ¬ Q none) :
    Omni p g s (.letIn e k) Q ↔ guard ∧ Omni p g s (k v) Q := by
  constructor
  · intro step
    cases step with
    | letIn firstStep nextStep failure =>
      obtain ⟨ok, value⟩ := (h _ _ _ (hn ∘ failure)).mp firstStep
      exact ⟨ok, nextStep _ _ value⟩
  · rintro ⟨ok, rest⟩
    exact chain ((h _ _ _ (by simp)).mpr ⟨ok,rfl⟩) rest

theorem litAtom {n} (x : Int) :
    atom (p := p) (.litNum (.u n) x) True (↑x : U n) := by
  intro g s Q _
  constructor
  · intro step
    cases step with
    | litU h => exact ⟨trivial,h⟩
  · exact fun h => Omni.litU h.2

theorem castAtom (x : U 32) :
    atom (p := p) (.callBuiltin [.u 32] (.u 64) Builtin.cast h![x]) True (x.zeroExtend 64) := by
  intro g s Q _
  constructor
  · intro step
    cases step with
    | callBuiltin h =>
      change Builtin.castOmni _ _ _ _ _ _ at h
      cases h with
      | ok result => exact ⟨trivial,result⟩
  · exact fun h => Omni.callBuiltin (Builtin.castOmni.ok h.2)

theorem skipIff {Q} : Omni p g s .skip Q ↔ Q (some (s,())) := by
  constructor
  · intro step
    cases step
    assumption
  · exact Omni.skip

theorem uLeqAtom {n} (x y : U n) :
    atom (p := p) (.callBuiltin [.u n,.u n] .bool Builtin.uLeq h![x,y])
      (True) (decide (x ≤ y)) := by
  intro g s Q hn
  constructor
  · intro step
    cases step with
    | callBuiltin h =>
      unfold Builtin.uLeq Builtin.newGenericTotalPureBuiltin Builtin.newGenericPureBuiltin at h
      cases h with
      | ok valid result => exact ⟨valid,result⟩
      | err _ bad => exact (hn bad).elim
  · rintro ⟨valid,result⟩
    apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := n) <;> first | exact result | exact valid

theorem uLtAtom {n} (x y : U n) :
    atom (p := p) (.callBuiltin [.u n,.u n] .bool Builtin.uLt h![x,y])
      (True) (decide (x < y)) := by
  intro g s Q hn
  constructor
  · intro step
    cases step with
    | callBuiltin h =>
      unfold Builtin.uLt Builtin.newGenericTotalPureBuiltin Builtin.newGenericPureBuiltin at h
      cases h with
      | ok valid result => exact ⟨valid,result⟩
      | err _ bad => exact (hn bad).elim
  · rintro ⟨valid,result⟩
    apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := n) <;> first | exact result | exact valid

theorem uEqAtom {n} (x y : U n) :
    atom (p := p) (.callBuiltin [.u n,.u n] .bool Builtin.uEq h![x,y])
      (True) (decide (x = y)) := by
  intro g s Q hn
  constructor
  · intro step
    cases step with
    | callBuiltin h =>
      unfold Builtin.uEq Builtin.newGenericTotalPureBuiltin Builtin.newGenericPureBuiltin at h
      cases h with
      | ok valid result => exact ⟨valid,result⟩
      | err _ bad => exact (hn bad).elim
  · rintro ⟨valid,result⟩
    apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := n) <;> first | exact result | exact valid

theorem uAddAtom {n} (x y : U n) :
    atom (p := p) (.callBuiltin [.u n,.u n] (.u n) Builtin.uAdd h![x,y])
      (x.toNat + y.toNat < 2 ^ n) (x + y) := by
  intro g s Q hn
  constructor
  · intro step
    cases step with
    | callBuiltin h =>
      unfold Builtin.uAdd Builtin.newGenericPureBuiltin at h
      cases h with
      | ok valid result => exact ⟨valid,result⟩
      | err _ bad => exact (hn bad).elim
  · rintro ⟨valid,result⟩
    apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := n) <;> first | exact result | exact valid

theorem uMulAtom {n} (x y : U n) :
    atom (p := p) (.callBuiltin [.u n,.u n] (.u n) Builtin.uMul h![x,y])
      (x.toNat * y.toNat < 2 ^ n) (x * y) := by
  intro g s Q hn
  constructor
  · intro step
    cases step with
    | callBuiltin h =>
      unfold Builtin.uMul Builtin.newGenericPureBuiltin at h
      cases h with
      | ok valid result => exact ⟨valid,result⟩
      | err _ bad => exact (hn bad).elim
  · rintro ⟨valid,result⟩
    apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := n) <;> first | exact result | exact valid

theorem uSubAtom {n} (x y : U n) :
    atom (p := p) (.callBuiltin [.u n,.u n] (.u n) Builtin.uSub h![x,y])
      (y ≤ x) (x - y) := by
  intro g s Q hn
  constructor
  · intro step
    cases step with
    | callBuiltin h =>
      unfold Builtin.uSub Builtin.newGenericPureBuiltin at h
      cases h with
      | ok valid result => exact ⟨valid,result⟩
      | err _ bad => exact (hn bad).elim
  · rintro ⟨valid,result⟩
    apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := n) <;> first | exact result | exact valid

theorem assertAtom (x : Bool) :
    atom (p := p) (.callBuiltin [.bool] .unit Builtin.assert h![x])
      (x = true) (()) := by
  intro g s Q hn
  constructor
  · intro step
    cases step with
    | callBuiltin h =>
      unfold Builtin.assert Builtin.newPureBuiltin Builtin.newGenericPureBuiltin at h
      cases h with
      | ok valid result => exact ⟨by simpa using (show (x == true) = true from valid),result⟩
      | err _ bad => exact (hn bad).elim
  · rintro ⟨valid,result⟩
    subst x
    apply Omni.callBuiltin
    apply Builtin.genericPureOmni.ok (a := ()) <;> first | exact result | rfl

theorem runBind {e : Expr (Tp.denote p) a} {guard v}
    (h : atom e guard v) {k : Tp.denote p a → Expr (Tp.denote p) .unit}
    {final : State p} :
    Omni p g s (.letIn e k) (fun z => z = some (final, ())) ↔
      guard ∧ Omni p g s (k v) (fun z => z = some (final, ())) :=
  bind h (by simp)

macro "reduceBody" : tactic => `(tactic|
  (repeat
    first
    | erw [OrderBand.runBind (OrderBand.litAtom _)]
    | erw [OrderBand.runBind (OrderBand.castAtom _)]
    | erw [OrderBand.runBind (OrderBand.uLeqAtom _ _)]
    | erw [OrderBand.runBind (OrderBand.uLtAtom _ _)]
    | erw [OrderBand.runBind (OrderBand.uEqAtom _ _)]
    | erw [OrderBand.runBind (OrderBand.uAddAtom _ _)]
    | erw [OrderBand.runBind (OrderBand.uMulAtom _ _)]
    | erw [OrderBand.runBind (OrderBand.uSubAtom _ _)]
    | erw [OrderBand.runBind (OrderBand.assertAtom _)]
   erw [OrderBand.skipIff]))
end OrderBand
