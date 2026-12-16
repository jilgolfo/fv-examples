import crates.signal.proofs.property_16.ModExp
import shared_proof_support.poseidon.Arithmetic

/-! Generator certificates for the scalar modulus and the factors needed
recursively. Each certificate supplies a generator and all factors with
multiplicity. Lean verifies the products, modular powers and induction. -/
namespace RLN.Signal.Pratt

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem units_3 : Units 3 :=
  certify 3 2 [2]
    (cons two (nil)) (by decide +kernel)

theorem units_5 : Units 5 :=
  certify 5 2 [2, 2]
    (cons two (cons two (nil))) (by decide +kernel)

theorem units_7 : Units 7 :=
  certify 7 3 [2, 3]
    (cons two (cons units_3 (nil))) (by decide +kernel)

theorem units_11 : Units 11 :=
  certify 11 2 [2, 5]
    (cons two (cons units_5 (nil))) (by decide +kernel)

theorem units_13 : Units 13 :=
  certify 13 2 [2, 2, 3]
    (cons two (cons two (cons units_3 (nil)))) (by decide +kernel)

theorem units_17 : Units 17 :=
  certify 17 3 [2, 2, 2, 2]
    (cons two (cons two (cons two (cons two (nil))))) (by decide +kernel)

theorem units_19 : Units 19 :=
  certify 19 2 [2, 3, 3]
    (cons two (cons units_3 (cons units_3 (nil)))) (by decide +kernel)

theorem units_23 : Units 23 :=
  certify 23 5 [2, 11]
    (cons two (cons units_11 (nil))) (by decide +kernel)

theorem units_29 : Units 29 :=
  certify 29 2 [2, 2, 7]
    (cons two (cons two (cons units_7 (nil)))) (by decide +kernel)

theorem units_31 : Units 31 :=
  certify 31 3 [2, 3, 5]
    (cons two (cons units_3 (cons units_5 (nil)))) (by decide +kernel)

theorem units_37 : Units 37 :=
  certify 37 2 [2, 2, 3, 3]
    (cons two (cons two (cons units_3 (cons units_3 (nil))))) (by decide +kernel)

theorem units_41 : Units 41 :=
  certify 41 6 [2, 2, 2, 5]
    (cons two (cons two (cons two (cons units_5 (nil))))) (by decide +kernel)

theorem units_47 : Units 47 :=
  certify 47 5 [2, 23]
    (cons two (cons units_23 (nil))) (by decide +kernel)

theorem units_53 : Units 53 :=
  certify 53 2 [2, 2, 13]
    (cons two (cons two (cons units_13 (nil)))) (by decide +kernel)

theorem units_71 : Units 71 :=
  certify 71 7 [2, 5, 7]
    (cons two (cons units_5 (cons units_7 (nil)))) (by decide +kernel)

theorem units_83 : Units 83 :=
  certify 83 2 [2, 41]
    (cons two (cons units_41 (nil))) (by decide +kernel)

theorem units_107 : Units 107 :=
  certify 107 2 [2, 53]
    (cons two (cons units_53 (nil))) (by decide +kernel)

theorem units_137 : Units 137 :=
  certify 137 3 [2, 2, 2, 17]
    (cons two (cons two (cons two (cons units_17 (nil))))) (by decide +kernel)

theorem units_223 : Units 223 :=
  certify 223 3 [2, 3, 37]
    (cons two (cons units_3 (cons units_37 (nil)))) (by decide +kernel)

theorem units_229 : Units 229 :=
  certify 229 6 [2, 2, 3, 19]
    (cons two (cons two (cons units_3 (cons units_19 (nil))))) (by decide +kernel)

theorem units_379 : Units 379 :=
  certify 379 2 [2, 3, 3, 3, 7]
    (cons two (cons units_3 (cons units_3 (cons units_3 (cons units_7 (nil)))))) (by decide +kernel)

theorem units_409 : Units 409 :=
  certify 409 21 [2, 2, 2, 3, 17]
    (cons two (cons two (cons two (cons units_3 (cons units_17 (nil)))))) (by decide +kernel)

theorem units_449 : Units 449 :=
  certify 449 3 [2, 2, 2, 2, 2, 2, 7]
    (cons two (cons two (cons two (cons two (cons two (cons two (cons units_7 (nil)))))))) (by decide +kernel)

theorem units_491 : Units 491 :=
  certify 491 2 [2, 5, 7, 7]
    (cons two (cons units_5 (cons units_7 (cons units_7 (nil))))) (by decide +kernel)

theorem units_661 : Units 661 :=
  certify 661 2 [2, 2, 3, 5, 11]
    (cons two (cons two (cons units_3 (cons units_5 (cons units_11 (nil)))))) (by decide +kernel)

theorem units_823 : Units 823 :=
  certify 823 3 [2, 3, 137]
    (cons two (cons units_3 (cons units_137 (nil)))) (by decide +kernel)

theorem units_853 : Units 853 :=
  certify 853 2 [2, 2, 3, 71]
    (cons two (cons two (cons units_3 (cons units_71 (nil))))) (by decide +kernel)

theorem units_983 : Units 983 :=
  certify 983 5 [2, 491]
    (cons two (cons units_491 (nil))) (by decide +kernel)

theorem units_1637 : Units 1637 :=
  certify 1637 2 [2, 2, 409]
    (cons two (cons two (cons units_409 (nil)))) (by decide +kernel)

theorem units_3691 : Units 3691 :=
  certify 3691 2 [2, 3, 3, 5, 41]
    (cons two (cons units_3 (cons units_3 (cons units_5 (cons units_41 (nil)))))) (by decide +kernel)

theorem units_4999 : Units 4999 :=
  certify 4999 3 [2, 3, 7, 7, 17]
    (cons two (cons units_3 (cons units_7 (cons units_7 (cons units_17 (nil)))))) (by decide +kernel)

theorem units_5501 : Units 5501 :=
  certify 5501 2 [2, 2, 5, 5, 5, 11]
    (cons two (cons two (cons units_5 (cons units_5 (cons units_5 (cons units_11 (nil))))))) (by decide +kernel)

theorem units_11003 : Units 11003 :=
  certify 11003 2 [2, 5501]
    (cons two (cons units_5501 (nil))) (by decide +kernel)

theorem units_20963 : Units 20963 :=
  certify 20963 2 [2, 47, 223]
    (cons two (cons units_47 (cons units_223 (nil)))) (by decide +kernel)

theorem units_41927 : Units 41927 :=
  certify 41927 5 [2, 20963]
    (cons two (cons units_20963 (nil))) (by decide +kernel)

theorem units_93001 : Units 93001 :=
  certify 93001 14 [2, 2, 2, 3, 5, 5, 5, 31]
    (cons two (cons two (cons two (cons units_3 (cons units_5 (cons units_5 (cons units_5 (cons units_31 (nil))))))))) (by decide +kernel)

theorem units_237073 : Units 237073 :=
  certify 237073 15 [2, 2, 2, 2, 3, 11, 449]
    (cons two (cons two (cons two (cons two (cons units_3 (cons units_11 (cons units_449 (nil)))))))) (by decide +kernel)

theorem units_1593227 : Units 1593227 :=
  certify 1593227 2 [2, 19, 41927]
    (cons two (cons units_19 (cons units_41927 (nil)))) (by decide +kernel)

theorem units_405928799 : Units 405928799 :=
  certify 405928799 22 [2, 11, 3691, 4999]
    (cons two (cons units_11 (cons units_3691 (cons units_4999 (nil))))) (by decide +kernel)

theorem units_639533339 : Units 639533339 :=
  certify 639533339 2 [2, 229, 853, 1637]
    (cons two (cons units_229 (cons units_853 (cons units_1637 (nil))))) (by decide +kernel)

theorem units_12048837557 : Units 12048837557 :=
  certify 12048837557 2 [2, 2, 7, 7, 661, 93001]
    (cons two (cons two (cons units_7 (cons units_7 (cons units_661 (cons units_93001 (nil))))))) (by decide +kernel)

theorem units_5156902474397 : Units 5156902474397 :=
  certify 5156902474397 2 [2, 2, 107, 12048837557]
    (cons two (cons two (cons units_107 (cons units_12048837557 (nil))))) (by decide +kernel)

theorem units_1670836401704629 : Units 1670836401704629 :=
  certify 1670836401704629 2 [2, 2, 3, 3, 3, 3, 5156902474397]
    (cons two (cons two (cons units_3 (cons units_3 (cons units_3 (cons units_3 (cons units_5156902474397 (nil)))))))) (by decide +kernel)

theorem units_65865678001877903 : Units 65865678001877903 :=
  certify 65865678001877903 5 [2, 83, 379, 1637, 639533339]
    (cons two (cons units_83 (cons units_379 (cons units_1637 (cons units_639533339 (nil)))))) (by decide +kernel)

theorem units_13818364434197438864469338081 : Units 13818364434197438864469338081 :=
  certify 13818364434197438864469338081 3 [2, 2, 2, 2, 2, 5, 823, 1593227, 65865678001877903]
    (cons two (cons two (cons two (cons two (cons two (cons units_5 (cons units_823 (cons units_1593227 (cons units_65865678001877903 (nil)))))))))) (by decide +kernel)

theorem field_units : Units Acir.p :=
  certify Acir.p 5 [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 13, 29, 983, 11003, 237073, 405928799, 1670836401704629, 13818364434197438864469338081]
    (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons two (cons units_3 (cons units_3 (cons units_13 (cons units_29 (cons units_983 (cons units_11003 (cons units_237073 (cons units_405928799 (cons units_1670836401704629 (cons units_13818364434197438864469338081 (nil))))))))))))))))))))))))))))))))))))))) (by decide +kernel)

end RLN.Signal.Pratt

namespace RLN.Signal
open Poseidon

/-- This is an existence result about a witness field. It does not depend
on the behavior of any unconstrained call. -/
theorem inverse_exists (x : F) (hx : x ≠ 0) : ∃ z : F, x*z = 1 := by
  have pos : 0 < x.val := Nat.pos_of_ne_zero (fun e => hx (Fin.ext e))
  obtain ⟨z,hz⟩ := Pratt.field_units.2 _ pos x.isLt
  refine ⟨field z, ?_⟩
  have e := congrArg field hz
  rwa [field_mod, field_mul, field_val, field_one] at e

end RLN.Signal
