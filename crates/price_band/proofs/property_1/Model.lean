import crates.price_band.proofs.satisfiability.Witness
import crates.shared_proof_support.Entry

open Lampe OrderBand
namespace Price

abbrev refN (x : X) := x.1.toNat
abbrev rateN (x : X) := x.2.1.toNat
abbrev tickN (x : X) := x.2.2.toNat
abbrev priceN (w : W) := w.1.toNat
abbrev widthN (w : W) := w.2.1.toNat
abbrev restN (w : W) := w.2.2.1.toNat
abbrev stepsN (w : W) := w.2.2.2.toNat

def S (x : X) (w : W) : Prop :=
  rateN x ≤ 10000 ∧ restN w < 10000 ∧ refN x * rateN x = widthN w * 10000 + restN w ∧
  refN x < priceN w + widthN w ∧ priceN w < refN x + widthN w ∧
  0 < tickN x ∧ priceN w = stepsN w * tickN x

def Actual (x : X) (w : W) : Prop :=
  rateN x ≤ 10000 ∧ restN w < 10000 ∧ refN x * rateN x = widthN w * 10000 + restN w ∧
  widthN w ≤ refN x ∧ refN x ≤ priceN w + widthN w ∧ priceN w < refN x + widthN w ∧
  priceN w = stepsN w * tickN x

theorem sampleIdeal : S (10000,100,5) (10050,100,0,2010) := by unfold S; decide

set_option maxHeartbeats 5000000
set_option maxRecDepth 32000

def bodyExpr (p : Prime) (x : X) (w : W) : Expr (Tp.denote p) .unit :=
  («price_band-0.0.0::main».fn.body (Tp.denote p) h![]).body h![x.1, x.2.1, x.2.2, w.1, w.2.1, w.2.2.1, w.2.2.2]

theorem lookup (p : Prime) (x : X) (w : W) :
    R p x w ↔ ∃ z, Run «price_band-0.0.0».Main.env ∅ z (bodyExpr p x w) := by
  constructor
  · rintro ⟨z,run⟩
    refine ⟨z, ?_⟩
    unfold Run at run
    cases run with
    | callDecl he mem hk hi ho body =>
      cases he
      simp only [«price_band-0.0.0».Main.env, List.mem_singleton] at mem
      have eq := congrArg FunctionDecl.fn mem
      dsimp only at eq
      subst_vars
      exact body
    | callTrait he => cases he
    | callLambda he => cases he
  · rintro ⟨z,body⟩
    exact ⟨z, Omni.callDecl («fn» := «price_band-0.0.0::main».fn) rfl (List.Mem.head _) rfl rfl rfl body⟩

theorem characterize (p : Prime) (x : X) (w : W) :
    R p x w ↔ Actual x w := by
  rw [lookup]
  simp only [bodyExpr, «price_band-0.0.0::main»]
  simp only [seqStep uLeqStep, seqStep uLtStep, seqStep assertStep, skipRun,
    seqStep uMulStep, seqStep uEqStep, seqStep uSubStep, seqStep uAddStep,
    seqStep castStep, seqStep litStep]
  have large (u : U 32) : u.toNat < 18446744073709551616 := by omega
  have prod (u v : U 32) : u.toNat * v.toNat < 18446744073709551616 := by
    exact Nat.mul_lt_mul_of_lt_of_lt u.isLt v.isLt
  have scaled : w.2.1.toNat * 10000 < 18446744073709551616 := by omega
  have plus : w.2.1.toNat * 10000 + w.2.2.1.toNat < 18446744073709551616 := by omega
  have total : x.1.toNat + w.2.1.toNat < 18446744073709551616 := by omega
  simp only [← BitVec.toNat_inj (n := 64)]
  simp [Actual, BitVec.le_def, BitVec.lt_def, refN, rateN, widthN, restN, stepsN,
    priceN, tickN, Nat.mod_eq_of_lt (large _), Nat.mod_eq_of_lt (prod _ _),
    Nat.mod_eq_of_lt scaled, Nat.mod_eq_of_lt plus, Nat.mod_eq_of_lt total]
  omega
end Price
