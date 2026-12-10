import frozen_deposits_refund.proofs.satisfiability.Relation
import frozen_deposits_refund.proofs.property_5.SparseCounterexample
import shared_proof_support.RefundSlots

namespace frozen_deposits_refund.properties
open Acir AcirLib Oxide.RefundHashes Oxide.RefundSlots AcirLib.Gadgets frozen_deposits_refund.transpile_acir_lean
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Original ABI amount and public return witness at each slot, in order. -/
def paddingPositions : List (Nat × Nat) := [(75, 1000), (160, 1001), (245, 1002), (330, 1003), (415, 1004)]

/-- A necessary consequence of the specified nonempty positive-prefix layout. -/
def hasLeadingActiveSlot (σ : Assignment) : Prop := (σ 75).val > 0

/-- Any slot of zero amount returns zero, for every accepted assignment. -/
theorem zero_padding_outputs (σ : Assignment) (h : Cert.program.accepts .upper σ) :
    ∀ slot ∈ paddingPositions, (σ slot.1).val = 0 → (σ slot.2).val = 0 := by
  intro slot mem
  simp only [paddingPositions, List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl | rfl | rfl | rfl | rfl
  · exact padding (pp := Cert.parts) h [(27, 14), (27, 15), (27, 16)] [(27, 19)] 10 75 4942 4943 4945 4548 1000 122 186 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(40, 164), (40, 165), (40, 166)] [(40, 169)] 10 160 7093 7094 7096 6700 1001 122 187 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(54, 116), (54, 117), (54, 118)] [(54, 121)] 10 245 9245 9246 9248 8852 1002 122 188 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(68, 68), (68, 69), (68, 70)] [(68, 73)] 10 330 11397 11398 11400 11004 1003 122 189 rfl rfl rfl
  · exact padding (pp := Cert.parts) h [(82, 20), (82, 21), (82, 22)] [(82, 25)] 10 415 13549 13550 13552 13156 1004 122 190 rfl rfl rfl

/-- The shipped program accepts an empty first slot followed by an active second slot. -/
theorem sparse_profile :
    (frozen_deposits_refund.proofs.property_5.SparseCounterexample.assignment 75).val = 0 ∧
    (frozen_deposits_refund.proofs.property_5.SparseCounterexample.assignment 160).val = 10 ∧
    (frozen_deposits_refund.proofs.property_5.SparseCounterexample.assignment 1000).val = 0 ∧
    (frozen_deposits_refund.proofs.property_5.SparseCounterexample.assignment 1001).val ≠ 0 := by
  decide +kernel

/-- Refutation of the specified nonempty positive-prefix requirement. -/
theorem sparse_batch_accepted :
    Cert.program.accepts .lower
        frozen_deposits_refund.proofs.property_5.SparseCounterexample.assignment ∧
    ¬ hasLeadingActiveSlot
        frozen_deposits_refund.proofs.property_5.SparseCounterexample.assignment := by
  refine ⟨frozen_deposits_refund.proofs.property_5.SparseCounterexample.accepted, ?_⟩
  rw [hasLeadingActiveSlot, sparse_profile.1]
  exact Nat.not_lt_zero 0

end frozen_deposits_refund.properties
