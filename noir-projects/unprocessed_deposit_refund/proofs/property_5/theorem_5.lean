import unprocessed_deposit_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundHashes
import AcirLib.Gadgets.Compare
import AcirLib.Gadgets.TruncField

namespace unprocessed_deposit_refund.properties
open Acir AcirLib AcirLib.Gadgets AcirLib.Shape Oxide.RefundHashes Oxide.RefundArithmetic
open unprocessed_deposit_refund.transpile_acir_lean unprocessed_deposit_refund.proofs.satisfiability
local instance : NeZero p := ⟨by decide⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000

private abbrev K : Nat := 64323764613183177041862057485226039389
private abbrev delta : Nat := 20746827117051438823981594372716013474
private abbrev offset : Nat := 31631953497925087476338759149270597631

/-- Recover the natural-number decomposition from the release candidate's range witnesses. -/
private theorem canonical_operand {σ : Assignment} (x q r t z y last : Nat)
    (hx : (σ x).val < 2 ^ 128)
    (splitOps : Holds .upper (trunc 11 128 254 x q r) σ)
    (carry : Holds .upper [az [] [(1,q),(p-1,t)] delta,rng t 126] σ)
    (eqTest : Holds .upper (isZero 9 (p-1) q K z y) σ)
    (endOps : Holds .upper [az [(1,r,y)] [(offset,y),(p-1,last)] 0,rng last 126] σ) :
    (σ r).val = (σ x).val := by
  obtain ⟨_,hq,hr,he,_⟩ := splitOps
  obtain ⟨hd,ht,_⟩ := carry
  obtain ⟨hw,hl,_⟩ := endOps
  have bq := opHolds_rng.mp hq
  have br := opHolds_rng.mp hr
  have bt := opHolds_rng.mp ht
  have bl := opHolds_rng.mp hl
  simp only [opHolds_az, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.one_mul,
    Nat.add_zero, Nat.zero_add] at he hd hw
  have sq := sub_mul_add (σ q).val (show 2^128 ≤ p by decide)
  have sr := sub_mul_add (σ r).val (Nat.le_of_lt one_lt_p)
  have st := sub_mul_add (σ t).val (Nat.le_of_lt one_lt_p)
  have sl := sub_mul_add (σ last).val (Nat.le_of_lt one_lt_p)
  simp only [Nat.one_mul] at sr st sl
  have congr : (σ x).val % p = (2^128 * (σ q).val + (σ r).val) % p :=
    mod_eq_of_add_eq he (u := (σ q).val + (σ r).val) (by rw [Nat.mul_add]; omega)
  have sumSmall : (σ q).val + delta < p := by
    have hb : 2^(254-128) + delta ≤ p := by decide
    omega
  have bound : (σ q).val + delta = (σ t).val := eq_of_add_eq hd (u := (σ t).val)
    (by omega) sumSmall (σ t).isLt
  have kBound : (σ q).val ≤ K := by
    have e : 2^126 = K + delta + 1 := by decide
    omega
  have low : (σ q).val = K → (σ r).val < 2^126 - offset := by
    intro hi
    rw [flag_of_eq eqTest hi, Nat.mul_one, Nat.mul_one] at hw
    have below : (σ r).val + offset < p := by
      have hh : 2^128 + offset ≤ p := by decide
      omega
    have eq := eq_of_add_eq hw (L := (σ r).val + offset) (R := (σ last).val) (u := (σ last).val)
      (by omega) below (σ last).isLt
    omega
  have orig := eq_of_noWrap (σ x).isLt congr br kBound low (by decide)
  omega

/-- At the specified 36-bit inbox position and cursor, an accepted refund compares the original
unsigned ABI values. The hash reconstruction and enforcement of the stated bounds are separate. -/
theorem canonical_inbox_comparison {x w} (hr : R .upper x w)
    (position : (x.getD 8 0).val < 2^36) (cursor : (w.getD 4 0).val ≤ 2^36) :
    (w.getD 4 0).val ≤ (x.getD 8 0).val := by
  obtain ⟨σ, h, rfl, rfl⟩ := hr
  change (σ 8).val < 2^36 at position
  change (σ 13).val ≤ 2^36 at cursor
  have idx := canonical_operand (σ := σ) 8 1027 1028 1030 1031 1032 1033 (by omega)
    (selected (pp := Cert.parts) h [(4,28),(4,29),(4,30),(4,33)] _ rfl)
    (selected (pp := Cert.parts) h [(4,34),(4,35)] _ rfl)
    (selected (pp := Cert.parts) h [(4,36),(4,37),(4,38)] _ rfl)
    (selected (pp := Cert.parts) h [(4,39),(4,40)] _ rfl)
  have cur := canonical_operand (σ := σ) 13 1034 1035 1037 1038 1039 1040 (by omega)
    (selected (pp := Cert.parts) h [(4,41),(4,42),(4,43),(4,46)] _ rfl)
    (selected (pp := Cert.parts) h [(4,47),(4,48)] _ rfl)
    (selected (pp := Cert.parts) h [(4,49),(4,50),(4,51)] _ rfl)
    (selected (pp := Cert.parts) h [(4,52),(4,53)] _ rfl)
  have yes := constant_at (pp := Cert.parts) h 4 59 1041 1 (by decide) rfl
  have less := flag_of_ltEq (s := .upper) (τ := σ) (n := 128) (a := 1028) (b := 1035)
    (q := 1041) (r := 1042) (by decide) (by omega) (by omega) (by omega)
    (bounded (pp := Cert.parts) h 4 55 1042 128 rfl)
    ((selected (pp := Cert.parts) h [(4,58)] [ltEq 128 1028 1035 1041 1042] rfl).1)
  change (σ 13).val ≤ (σ 8).val
  rw [yes,idx,cur] at less
  split at less <;> omega

end unprocessed_deposit_refund.properties
