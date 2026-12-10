import frozen_deposits_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundSlots

namespace frozen_deposits_refund.properties
open Acir AcirLib Oxide.RefundHashes Oxide.RefundSlots AcirLib.Gadgets frozen_deposits_refund.transpile_acir_lean
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- For each slot, its original amount, intermediate inner nullifier and public return. -/
def nullifierPositions : List (Nat × Nat × Nat) := [(75, 4543, 1000), (160, 6696, 1001), (245, 8848, 1002), (330, 11000, 1003), (415, 13152, 1004)]

/-- Under the BN254 no-zero-divisors law, each public slot selects its corresponding token-siloed
hash or zero using the original ABI amount. The inner derivation and freshness have separate obligations. -/
theorem selected_nullifiers (field : NoZeroDivisors) (σ : Assignment) (h : Cert.program.accepts .upper σ) :
    ∀ slot ∈ nullifierPositions, (σ slot.2.2).val = if (σ slot.1).val = 0 then 0
      else hashPair 57496191 (σ ABI.l2_token.first).val (σ slot.2.1).val := by
  intro slot mem
  simp only [nullifierPositions, List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl | rfl | rfl | rfl | rfl
  · have hs := selectDigest (pp := Cert.parts) field h [(27, 14), (27, 15), (27, 16)] [(27, 19)] 10 75 4942 4943 4945 4548 1000 122 186 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 24 181 4547 7 4543 1094 4548 4549 4550 4551 57496191
      (constant_at (pp := Cert.parts) h 24 180 4547 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 165 1094 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(40, 164), (40, 165), (40, 166)] [(40, 169)] 10 160 7093 7094 7096 6700 1001 122 187 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 38 132 4547 7 6696 1094 6700 6701 6702 6703 57496191
      (constant_at (pp := Cert.parts) h 24 180 4547 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 165 1094 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(54, 116), (54, 117), (54, 118)] [(54, 121)] 10 245 9245 9246 9248 8852 1002 122 188 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 52 84 4547 7 8848 1094 8852 8853 8854 8855 57496191
      (constant_at (pp := Cert.parts) h 24 180 4547 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 165 1094 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(68, 68), (68, 69), (68, 70)] [(68, 73)] 10 330 11397 11398 11400 11004 1003 122 189 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 66 36 4547 7 11000 1094 11004 11005 11006 11007 57496191
      (constant_at (pp := Cert.parts) h 24 180 4547 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 165 1094 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs
  · have hs := selectDigest (pp := Cert.parts) field h [(82, 20), (82, 21), (82, 22)] [(82, 25)] 10 415 13549 13550 13552 13156 1004 122 190 rfl rfl rfl
    have digest := hashPair_at (pp := Cert.parts) h 79 188 4547 7 13152 1094 13156 13157 13158 13159 57496191
      (constant_at (pp := Cert.parts) h 24 180 4547 57496191 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 165 1094 55340232221128654848 (by decide) rfl) rfl
    rw [digest] at hs
    exact hs

end frozen_deposits_refund.properties
