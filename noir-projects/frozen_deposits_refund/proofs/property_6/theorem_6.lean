import frozen_deposits_refund.proofs.satisfiability.Relation
import shared_proof_support.RefundSlots

namespace frozen_deposits_refund.properties
open Acir AcirLib Oxide.RefundHashes Oxide.RefundSlots AcirLib.Gadgets frozen_deposits_refund.transpile_acir_lean
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Original amount and two children at the last item tree compression for every slot. -/
def itemRootInputs : List (Nat × Nat × Nat) := [(75, 4535, 4536), (160, 6689, 6690), (245, 8841, 8842), (330, 10993, 10994), (415, 13145, 13146)]

/-- Every active slot binds its last item compression to the original frozen-header root.
This theorem assumes the field law for the activity test. The complete leaf and path have separate obligations. -/
theorem item_root_binding (field : NoZeroDivisors) (σ : Assignment) (h : Cert.program.accepts .upper σ) :
    ∀ slot ∈ itemRootInputs, (σ slot.1).val ≠ 0 →
      (σ (ABI.frozen_tip.first + 2)).val = hashPair 2982624097 (σ slot.2.1).val (σ slot.2.2).val := by
  intro slot mem
  simp only [itemRootInputs, List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl | rfl | rfl | rfl | rfl
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(27, 14), (27, 15), (27, 16)] [(27, 19)] 10 75 4942 4943 4945 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 27 17 10 4537 4943 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 24 176 1091 4535 4536 1094 4537 4538 4539 4540 2982624097 (constant_at (pp := Cert.parts) h 2 160 1091 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 165 1094 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(40, 164), (40, 165), (40, 166)] [(40, 169)] 10 160 7093 7094 7096 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 40 167 10 6691 7094 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 38 129 1091 6689 6690 1094 6691 6692 6693 6694 2982624097 (constant_at (pp := Cert.parts) h 2 160 1091 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 165 1094 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(54, 116), (54, 117), (54, 118)] [(54, 121)] 10 245 9245 9246 9248 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 54 119 10 8843 9246 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 52 81 1091 8841 8842 1094 8843 8844 8845 8846 2982624097 (constant_at (pp := Cert.parts) h 2 160 1091 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 165 1094 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(68, 68), (68, 69), (68, 70)] [(68, 73)] 10 330 11397 11398 11400 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 68 71 10 10995 11398 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 66 33 1091 10993 10994 1094 10995 10996 10997 10998 2982624097 (constant_at (pp := Cert.parts) h 2 160 1091 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 165 1094 55340232221128654848 (by decide) rfl) rfl)
  · intro active
    have flags := activeFlags (pp := Cert.parts) field h [(82, 20), (82, 21), (82, 22)] [(82, 25)] 10 415 13549 13550 13552 rfl rfl active
    have root := membershipRoot (pp := Cert.parts) h 82 23 10 13147 13550 flags.1 rfl
    exact (congrArg Fin.val root).trans (hashPair_at (pp := Cert.parts) h 79 185 1091 13145 13146 1094 13147 13148 13149 13150 2982624097 (constant_at (pp := Cert.parts) h 2 160 1091 2982624097 (by decide) rfl) (constant_at (pp := Cert.parts) h 2 165 1094 55340232221128654848 (by decide) rfl) rfl)

end frozen_deposits_refund.properties
