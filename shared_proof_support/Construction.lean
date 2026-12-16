import shared_proof_support.poseidon.Hash
import AcirLib.ShapeLemmas

/-!
Building one joint witness. A rank assigns each wire to its writing stage,
with rank zero reserved for supplied inputs. An extension through stage n
must preserve all previous stages and only depend on values up to stage n.
-/
namespace RLN
open Acir Poseidon

abbrev Rank := Nat → Nat
abbrev Condition := Env → Prop

def Fixed (r : Rank) (n : Nat) (σ τ : Env) := ∀ j, r j ≤ n → τ j = σ j
def Stable (r : Rank) (n : Nat) (C : Condition) :=
  ∀ ⦃σ τ⦄, Fixed r n σ τ → C σ → C τ

structure Builds (r : Rank) (A : Condition) (l u : Nat) (C : Condition) : Prop where
  le : l ≤ u
  stable : Stable r u C
  extend : ∀ σ, A σ → ∃ τ, Fixed r l σ τ ∧ C τ

theorem Fixed.weaken {r : Rank} {l u : Nat} {σ τ : Env} (h : Fixed r u σ τ)
    (le : l ≤ u) : Fixed r l σ τ :=
  fun i hi => h i (Nat.le_trans hi le)

theorem Builds.join {r : Rank} {A X Y : Condition} {l k u : Nat}
    (a : Builds r A l k X) (b : Builds r A k u Y) (ha : Stable r 0 A) :
    Builds r A l u (fun σ => X σ ∧ Y σ) := by
  refine ⟨Nat.le_trans a.le b.le, ?_, ?_⟩
  · intro σ τ h hC
    exact ⟨a.stable (h.weaken b.le) hC.1, b.stable h hC.2⟩
  · intro σ h
    obtain ⟨τ, hτ, hx⟩ := a.extend σ h
    obtain ⟨υ, hυ, hy⟩ := b.extend τ (ha (hτ.weaken (Nat.zero_le _)) h)
    exact ⟨υ, fun i hi => (hυ i (Nat.le_trans hi a.le)).trans (hτ i hi),
      a.stable hυ hx, hy⟩

theorem Builds.change {r : Rank} {A X Y : Condition} {l u : Nat}
    (a : Builds r A l u X) (h : ∀ σ, X σ ↔ Y σ) : Builds r A l u Y := by
  have : X = Y := funext (fun σ => propext (h σ))
  exact this ▸ a

theorem entry_iff {s : Side} {P : Program} {σ : Assignment} {c : Circuit}
    (h : P.functions[0]? = some c) : P.accepts s σ ↔ Run s P σ [] c.opcodes := by
  constructor
  · rintro ⟨d,hd,hd'⟩
    rw [h] at hd
    cases hd
    cases hd' with | intro run => exact run
  · intro run
    exact ⟨c,h,.intro run⟩

structure Call where
  hash : Hash
  names : List Nat

namespace Call

def wire (b : Call) (i : Nat) := b.names.getD i 0
def ops (b : Call) : List Opcode :=
  b.hash.es.map fun e => .assertZero (AcirLib.Shape.renameExpr b.wire e)
def holds (b : Call) (σ : Env) : Prop := Satisfies (σ ∘ b.wire) b.hash.es

theorem output (b : Call) {σ : Env} (h : b.holds σ) :
    σ (b.wire (b.hash.size-1)) = b.hash.result (σ ∘ b.wire) :=
  b.hash.output _ h

theorem run {s P σ mem} (b : Call) (rest : List Opcode) :
    Run s P σ mem (b.ops ++ rest) ↔ b.holds σ ∧ Run s P σ mem rest := by
  unfold ops holds Satisfies
  induction b.hash.es with
  | nil => simp
  | cons e es ih =>
    rw [List.map_cons, List.cons_append]
    simp only [List.forall_mem_cons]
    constructor
    · intro h
      cases h with
      | assertZero he hrest =>
        rw [AcirLib.Shape.eval_renameExpr] at he
        exact ⟨⟨he, (ih.mp hrest).1⟩, (ih.mp hrest).2⟩
    · rintro ⟨⟨he, hes⟩, hrest⟩
      exact .assertZero (by rw [AcirLib.Shape.eval_renameExpr]; exact he) (ih.mpr ⟨hes,hrest⟩)

def located (b : Call) (r : Rank) (k : Nat) : Bool :=
  decide (b.names.length = b.hash.size) && decide b.names.Nodup &&
    (List.range b.hash.size).all fun i =>
      if i < b.hash.arity then decide (r (b.wire i) ≤ k) else decide (r (b.wire i) = k+1)

theorem at_index (b : Call) (i : Nat) (hi : i < b.names.length) :
    b.wire i = b.names[i] := by
  rw [wire, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi]
  rfl

theorem builds (b : Call) {r : Rank} {k : Nat} (ok : b.located r k) (A : Condition) :
    Builds r A k (k+1) b.holds := by
  simp only [located, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, List.mem_range] at ok
  obtain ⟨⟨len, nd⟩, ranks⟩ := ok
  have bound : ∀ i, i < b.hash.size → r (b.wire i) ≤ k+1 := by
    intro i hi
    have hr := ranks i hi
    split at hr <;> simp only [decide_eq_true_eq] at hr <;> omega
  have ar := b.hash.bounds
  refine ⟨by omega, ?_, ?_⟩
  · intro σ τ h hc
    have agree : Same b.hash.size (τ ∘ b.wire) (σ ∘ b.wire) :=
      fun i hi => h _ (bound i hi)
    have init : Same b.hash.arity (τ ∘ b.wire) (σ ∘ b.wire) :=
      fun i hi => agree i (by omega)
    rw [holds, b.hash.spec, b.hash.depends _ _ init]
    exact fun i hi => (agree i hi).trans ((b.hash.spec _).mp hc i hi)
  · intro σ _
    let localW := b.hash.wires (σ ∘ b.wire)
    let τ : Env := fun j => if j ∈ b.names then localW (b.names.idxOf j) else σ j
    have all : Same b.hash.size (τ ∘ b.wire) localW := by
      intro i hi
      have ilt : i < b.names.length := by omega
      change τ (b.wire i) = localW i
      rw [at_index _ _ ilt]
      simp only [τ, ite_eq_left (List.getElem_mem ilt), nd.idxOf_getElem i ilt]
    refine ⟨τ, ?_, ?_⟩
    · intro j hj
      by_cases hj' : j ∈ b.names
      · let i := b.names.idxOf j
        have ilt : i < b.names.length := List.idxOf_lt_length_of_mem hj'
        have e : b.wire i = j := (b.at_index i ilt).trans (List.getElem_idxOf ilt)
        have hi : i < b.hash.arity := by
          have hr := ranks i (by omega)
          split at hr
          · assumption
          · rw [decide_eq_true_eq, e] at hr
            omega
        rw [← e]
        exact (all i (by omega)).trans (b.hash.init _ i hi).symm
      · simp [τ, hj']
    · have eq : Same b.hash.arity (τ ∘ b.wire) (σ ∘ b.wire) :=
        fun i hi => (all i (by omega)).trans (b.hash.init _ i hi).symm
      rw [holds, b.hash.spec, b.hash.depends _ _ eq]
      exact all

end Call
end RLN
