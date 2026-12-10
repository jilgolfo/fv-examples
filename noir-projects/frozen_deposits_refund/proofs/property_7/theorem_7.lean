import frozen_deposits_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundSlots

namespace frozen_deposits_refund.properties
open Acir AcirLib Oxide.RefundHashes Oxide.RefundSlots AcirLib.Gadgets frozen_deposits_refund.transpile_acir_lean
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Original amount and two children at the last predecessor tree compression for every slot. -/
def predecessorRootInputs : List (Nat × Nat × Nat) := [(75, 4936, 4937), (160, 7087, 7088), (245, 9239, 9240), (330, 11391, 11392), (415, 13543, 13544)]

/-- Every active slot binds its last predecessor compression to the original frozen-header root.
This theorem assumes the field law for the activity test. The complete leaf and path have separate obligations. -/
theorem predecessor_root_binding (field : NoZeroDivisors) (σ : Assignment) (h : Cert.program.accepts .upper σ) :
    ∀ slot ∈ predecessorRootInputs, (σ slot.1).val ≠ 0 →
      (σ (ABI.frozen_tip.first + 6)).val = hashPair 1157584160 (σ slot.2.1).val (σ slot.2.2).val := by
  intro slot mem
  simp only [predecessorRootInputs, List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl | rfl | rfl | rfl | rfl
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(27, 14), (27, 15), (27, 16)] [(27, 19)] 10 75 4942 4943 4945 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 27 21 14 4938 4945 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 27 13 4689 4936 4937 1094 4938 4939 4940 4941 1157584160 (constant_at (pp := Cert.parts) h 26 5 4689 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 165 1094 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(40, 164), (40, 165), (40, 166)] [(40, 169)] 10 160 7093 7094 7096 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 40 171 14 7089 7096 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 40 163 4689 7087 7088 1094 7089 7090 7091 7092 1157584160 (constant_at (pp := Cert.parts) h 26 5 4689 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 165 1094 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(54, 116), (54, 117), (54, 118)] [(54, 121)] 10 245 9245 9246 9248 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 54 123 14 9241 9248 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 54 115 4689 9239 9240 1094 9241 9242 9243 9244 1157584160 (constant_at (pp := Cert.parts) h 26 5 4689 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 165 1094 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(68, 68), (68, 69), (68, 70)] [(68, 73)] 10 330 11397 11398 11400 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 68 75 14 11393 11400 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 68 67 4689 11391 11392 1094 11393 11394 11395 11396 1157584160 (constant_at (pp := Cert.parts) h 26 5 4689 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 165 1094 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(82, 20), (82, 21), (82, 22)] [(82, 25)] 10 415 13549 13550 13552 rfl rfl active
    have root := predecessorRoot (pp := Cert.parts) h 82 27 14 13545 13552 flags.2 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 82 19 4689 13543 13544 1094 13545 13546 13547 13548 1157584160 (constant_at (pp := Cert.parts) h 26 5 4689 1157584160 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 165 1094 55340232221128654848 (by decide) rfl) rfl)

end frozen_deposits_refund.properties
