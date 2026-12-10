import unprocessed_deposit_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundArithmetic

namespace unprocessed_deposit_refund.properties
local instance : NeZero Acir.p := ⟨by decide⟩

open Acir AcirLib Oxide.RefundArithmetic unprocessed_deposit_refund.transpile_acir_lean unprocessed_deposit_refund.proofs.satisfiability

set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- A canonical amount admits a 128-bit expansion and satisfies the actual entry range opcode
on the lower side. Other parts of the trace can choose all other witnesses. -/
theorem realize_amount (σ : Assignment) (h : (σ ABI.amount.first).val < 2 ^ 128) :
    (∃ bits : List Bool, bits.length = 128 ∧ binaryValue bits = (σ ABI.amount.first).val) ∧
    ∃ b : BlackBox, mainOp Cert.parts 0 0 = some (.blackBox b) ∧ b.holds .lower σ := by
  refine ⟨binary_of_lt _ _ h, .range (.wit 4) 128, rfl, ?_⟩
  exact (Sem.bitLength_le_iff _ _).mpr h

end unprocessed_deposit_refund.properties
