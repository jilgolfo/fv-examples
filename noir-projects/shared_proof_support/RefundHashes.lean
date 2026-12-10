import shared_proof_support.RefundArithmetic
import AcirLib.Gadgets.Radix
import AcirLib.Gadgets.Swap

namespace Oxide.RefundHashes
open Acir AcirLib AcirLib.Shape AcirLib.Gadgets

/-- Selection of stateless opcode facts from a successful certified main function. -/
theorem selected {s : Side} {σ : Assignment} {pp : Wire.ProgramParts}
    (h : pp.program.accepts s σ) (coords : List (Nat × Nat)) (ops : List Opcode)
    (check : coords.map (fun q => mainOp pp q.1 q.2) = ops.map some) :
    Holds s ops σ := by
  apply holds_iff_forall.mpr
  intro op mem
  have hm := List.mem_map_of_mem (f := some) mem
  rw [← check] at hm
  obtain ⟨⟨j,k⟩, _, hj⟩ := List.mem_map.mp hm
  cases op with
  | assertZero e => exact assertZero_at h j k hj
  | blackBox b => exact blackBox_at h j k hj
  | _ => trivial

def hashPair (tag a b : Nat) : Nat :=
  (BlackBox.Poseidon2.permute [tag, a, b, 3 * 2^64]).headD 0

theorem hashPair_at {s : Side} {σ : Assignment} {pp : Wire.ProgramParts}
    (h : pp.program.accepts s σ) (j k t a b iv o q u v tag : Nat)
    (ht : (σ t).val = tag) (hi : (σ iv).val = 3*2^64)
    (op : mainOp pp j k = some (.blackBox (.poseidon2Permutation
      [.wit t,.wit a,.wit b,.wit iv] [o,q,u,v]))) :
    (σ o).val = hashPair tag (σ a).val (σ b).val := by
  have hb := blackBox_at h j k op
  simp only [BlackBox.holds, List.map_cons, List.map_nil, Input.eval, ht, hi] at hb
  rw [hashPair, ← hb.2]
  rfl

theorem constant_at {s : Side} {σ : Assignment} {pp : Wire.ProgramParts}
    (h : pp.program.accepts s σ) (j k w c : Nat) (hc : c < p)
    (op : mainOp pp j k = some (.assertZero ⟨[], [(p-1,w)], c⟩)) : (σ w).val = c :=
  val_eq_of_const_sub hc (assertZero_at h j k op)

theorem add_mod_at {s : Side} {σ : Assignment} {pp : Wire.ProgramParts}
    (h : pp.program.accepts s σ) (j k a b o : Nat)
    (op : mainOp pp j k = some (.assertZero ⟨[], [(1,a),(1,b),(p-1,o)],0⟩)) :
    (σ o).val = ((σ a).val + (σ b).val) % p := by
  have he := assertZero_at h j k op
  simp only [Expr.eval, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    Nat.one_mul, Nat.zero_add, Nat.add_zero] at he
  exact (mod_eq_of_add_pred_mul (σ o).isLt (by simpa only [Nat.add_assoc] using he)).symm

def lanes (σ : Assignment) (ws : List Nat) := ws.map (fun w => (σ w).val)
theorem perm_at {s : Side} {σ : Assignment} {pp : Wire.ProgramParts}
    (h : pp.program.accepts s σ) (j k : Nat) (xs ys : List Nat)
    (op : mainOp pp j k = some (.blackBox (.poseidon2Permutation (xs.map Input.wit) ys))) :
    lanes σ ys = BlackBox.Poseidon2.permute (lanes σ xs) := by
  have hb := (blackBox_at h j k op).2
  simpa [lanes, List.map_map, Function.comp_def, Input.eval] using hb

/-- Absorb a block of three field values into the rate lanes of a four-lane Poseidon2 state. -/
def absorb (msg : List Nat) (st : List Nat) : List Nat :=
  BlackBox.Poseidon2.permute
    [((msg.getD 0 0) + st.getD 0 0) % p, ((msg.getD 1 0) + st.getD 1 0) % p,
     ((msg.getD 2 0) + st.getD 2 0) % p, st.getD 3 0]

/-- Hash the 23 fields of the Aztec v6 block header after its domain tag. -/
def headerHash (h : List Nat) : Nat :=
  let first := BlackBox.Poseidon2.permute [4195546849,h.getD 0 0,h.getD 1 0,24*2^64]
  ((List.range 7).foldl (fun st i => absorb ((h.drop (2+3*i)).take 3) st) first).headD 0

/-- A position supplies its path bits least significant first. At a right child the sibling
occupies the left hash lane. The leaf and root use the original field representatives. -/
def parent (bit sibling leaf : Nat) : Nat :=
  hashPair 2982624097 (if bit = 1 then sibling else leaf) (if bit = 1 then leaf else sibling)

inductive Opening : Nat → List (Nat × Nat) → Nat → Prop
  | root (r : Nat) : Opening r [] r
  | branch {leaf b sibling next rest r} (eqn : next = parent b sibling leaf)
      (tail : Opening next rest r) : Opening leaf ((b,sibling) :: rest) r

theorem swapParent {s : Side} {σ : Assignment} {pp : Wire.ProgramParts}
    (h : pp.program.accepts s σ) (coords : List (Nat × Nat))
    (b c x u v l r j k t iv o q a z : Nat)
    (ht : (σ t).val = 2982624097) (hi : (σ iv).val = 3 * 2^64) (bit : (σ b).val < 2)
    (ops : coords.map (fun p => mainOp pp p.1 p.2) = (condSwap b c x u v l r).map some)
    (perm : mainOp pp j k = some (.blackBox (.poseidon2Permutation
      [.wit t,.wit l,.wit r,.wit iv] [o,q,a,z]))) :
    (σ o).val = parent (σ b).val (σ x).val (σ c).val := by
  obtain ⟨hl,hr⟩ := condSwap_spec bit (selected h coords _ ops)
  exact (hashPair_at h j k t l r iv o q a z _ ht hi perm).trans (by rw [hl,hr,parent])

/-- First round of the second opening, specialized to a zero leaf by the compiler. -/
theorem zeroParent {s : Side} {σ : Assignment} {pp : Wire.ProgramParts}
    (h : pp.program.accepts s σ) (b x l r j₁ k₁ j₂ k₂ j k t iv o q a z : Nat)
    (ht : (σ t).val = 2982624097) (hi : (σ iv).val = 3 * 2^64) (bit : (σ b).val < 2)
    (left : mainOp pp j₁ k₁ = some (.assertZero ⟨[(1,x,b)],[(p-1,l)],0⟩))
    (right : mainOp pp j₂ k₂ = some (.assertZero ⟨[(p-1,x,b)],[(1,x),(p-1,r)],0⟩))
    (perm : mainOp pp j k = some (.blackBox (.poseidon2Permutation
      [.wit t,.wit l,.wit r,.wit iv] [o,q,a,z]))) :
    (σ o).val = parent (σ b).val (σ x).val 0 := by
  have hl := val_eq_of_mul_sub (assertZero_at h j₁ k₁ left)
  have hr := assertZero_at h j₂ k₂ right
  have hp := hashPair_at h j k t l r iv o q a z _ ht hi perm
  have sx := sub_mul_add (σ x).val (Nat.le_of_lt one_lt_p)
  have sr := sub_mul_add (σ r).val (Nat.le_of_lt one_lt_p)
  simp only [Expr.eval, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    Nat.one_mul, Nat.add_zero] at hr sx sr
  rcases (show (σ b).val = 0 ∨ (σ b).val = 1 by omega) with hb | hb
  · simp only [hb,Nat.mul_zero,Nat.zero_mod,Nat.zero_add] at hl hr
    have eq := eq_of_add_pred_mul (σ x).isLt (σ r).isLt hr
    simpa [parent, hb, hl, ← eq] using hp
  · simp only [hb,Nat.mul_one,Nat.mod_eq_of_lt (σ x).isLt] at hl hr
    have eq := eq_of_add_eq hr (L := 0) (R := (σ r).val) (u := (σ x).val + (σ r).val)
      (by rw [Nat.mul_add]; omega) p_pos (σ r).isLt
    simpa [parent, hb, hl, ← eq] using hp

end Oxide.RefundHashes
