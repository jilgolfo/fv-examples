import AcirLib.Opcode
import AcirLib.Gadgets.Overflow
import AcirLib.Linear

namespace Oxide.RefundArithmetic
open Acir AcirLib AcirLib.Shape AcirLib.Gadgets

theorem bounded {s : Side} {σ : Assignment} {pp : Wire.ProgramParts} (h : pp.program.accepts s σ)
    (j k w bits : Nat) (hop : mainOp pp j k = some (.blackBox (.range (.wit w) bits))) :
    (σ w).val < 2 ^ bits :=
  val_lt_of_range (blackBox_at h j k hop)

theorem nonzero {s : Side} {σ : Assignment} {pp : Wire.ProgramParts} (h : pp.program.accepts s σ)
    (j k a inv : Nat)
    (hop : mainOp pp j k = some (.assertZero ⟨[(1, a, inv)], [], p-1⟩)) :
    (σ a).val ≠ 0 := by
  have he := assertZero_at h j k hop
  intro hz
  simp [Expr.eval, hz, p] at he

theorem add128 {s : Side} {σ : Assignment} {pp : Wire.ProgramParts} (h : pp.program.accepts s σ)
    (j k rj rk a b c : Nat) (ha : (σ a).val < 2^128) (hb : (σ b).val < 2^128)
    (hop : some ((addChecked 128 a b c)[0]!) = mainOp pp j k)
    (hr : mainOp pp rj rk = some (.blackBox (.range (.wit c) 128))) :
    (σ c).val = (σ a).val + (σ b).val ∧ (σ c).val < 2^128 := by
  have he : (canon ⟨[], [(1,a), (1,b), (p-1,c)], 0⟩).eval σ = 0 :=
    assertZero_at h j k hop.symm
  have range := blackBox_at h rj rk hr
  have hs := addChecked_spec (n := 128) (s := s) (a := a) (b := b) (r := c)
    (by decide) ha hb ⟨he, range, trivial⟩
  exact ⟨hs.1, val_lt_of_range range⟩

def binaryValue : List Bool → Nat
  | [] => 0
  | b :: rest => b.toNat + 2 * binaryValue rest

theorem binary_of_lt (n value : Nat) (h : value < 2^n) :
    ∃ bits : List Bool, bits.length = n ∧ binaryValue bits = value := by
  induction n generalizing value with
  | zero =>
    simp at h
    exact ⟨[], rfl, by simpa [binaryValue] using h.symm⟩
  | succ n ih =>
    rw [Nat.pow_succ] at h
    obtain ⟨bs, hl, hv⟩ := ih (value / 2) (by omega)
    refine ⟨decide (value % 2 = 1) :: bs, by simp [hl], ?_⟩
    simp only [binaryValue, hv]
    by_cases b : value % 2 = 1 <;> simp [b] <;> omega

theorem prefix_le_total (a : List Nat) (n : Nat) : (a.take n).sum ≤ a.sum := by
  have h := congrArg List.sum (List.take_append_drop n a)
  rw [List.sum_append] at h
  omega

end Oxide.RefundArithmetic
