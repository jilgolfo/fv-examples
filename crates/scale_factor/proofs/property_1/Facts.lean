import crates.scale_factor.proofs.satisfiability.theorem

open Lampe
namespace Ledger.scale_factor
set_option maxHeartbeats 1500000

def S (a y : F) := y = a^2+1 ∧ y ≠ 0

def root : F := 21888242871839275217838484774961031246007050428528088939761107053157389710902

theorem honest : R 3 10 ∧ S 3 10 := by rw [run]; unfold S; decide

theorem zeroScale : R root 0 ∧ ¬ S root 0 := by
  rw [run]
  unfold S root
  decide

theorem formula (a y : F) : R a y ↔ y = a^2+1 := by rw [run,pow_two]

end Ledger.scale_factor
