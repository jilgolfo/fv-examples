import unprocessed_deposit_refund.proofs.property_6.theorem_6
import shared_proof_support.RefundPermutation
import shared_proof_support.RefundSum

namespace unprocessed_deposit_refund.properties
open Acir AcirLib Oxide.RefundHashes Oxide.RefundSum Oxide.RefundPermutation unprocessed_deposit_refund.transpile_acir_lean
local instance : NeZero p := ⟨by decide⟩

set_option maxHeartbeats 1000000
set_option maxRecDepth 100000

def nullifierGates : List (Nat × Nat) := [(2, 160), (64, 114), (64, 115), (64, 116), (64, 117), (64, 118), (64, 119), (64, 120), (64, 121), (64, 122), (64, 123)]

/-- Every prescribed nullifier derived from the original message, token and master scalar can be
realized in the certified return fragment while keeping the entire ABI fixed. -/
theorem realize_nullifier (σ : Assignment)
    (returned : (σ ABI.return_value.first).val = hashPair 57496191 (σ ABI.l2_token.first).val
      (hashPair 3551547679 (σ ABI.message_hash.first).val
        (applicationKey (σ 77).val (σ 76).val (σ ABI.l2_token.first).val))) :
    ∃ τ : Assignment, (∀ w, w < 579 → τ w = σ w) ∧
      ∀ jk ∈ nullifierGates, GateAt Cert.parts τ jk.1 jk.2 := by
  obtain ⟨a,b,c,d,first⟩ := permutation_available 242137788 (σ 77).val (σ 76).val (4*2^64)
  let nextLane := Fin.ofNat p ((σ 9).val + a.val)
  obtain ⟨e,f,g,h,second⟩ := permutation_available nextLane.val b.val c.val d.val
  obtain ⟨i,j,k,l,inner⟩ := permutation_available 3551547679 (σ 7).val e.val (3*2^64)
  obtain ⟨m,n,q,s,outer⟩ := permutation_available 57496191 (σ 9).val i.val (3*2^64)
  have app : e.val = applicationKey (σ 77).val (σ 76).val (σ 9).val := by
    unfold applicationKey
    rw [← first]
    exact congrArg (fun st : List Nat => st.headD 0) second
  have ih : i.val = hashPair 3551547679 (σ 7).val e.val := congrArg (fun st : List Nat => st.headD 0) inner
  have oh : m.val = hashPair 57496191 (σ 9).val i.val := congrArg (fun st : List Nat => st.headD 0) outer
  rw [ih,app] at oh
  have eq : (σ 578).val = m.val := returned.trans oh.symm
  let τ : Assignment := fun w => if w < 579 then σ w else match w with
    | 668 => ⟨55340232221128654848, by decide⟩
    | 8980 => ⟨242137788, by decide⟩
    | 8981 => ⟨73786976294838206464, by decide⟩
    | 8982 => a
    | 8983 => b
    | 8984 => c
    | 8985 => d
    | 8986 => nextLane
    | 8987 => e
    | 8988 => f
    | 8989 => g
    | 8990 => h
    | 8991 => ⟨3551547679, by decide⟩
    | 8992 => i
    | 8993 => j
    | 8994 => k
    | 8995 => l
    | 8996 => ⟨57496191, by decide⟩
    | 8997 => m
    | 8998 => n
    | 8999 => q
    | 9000 => s
    | w => σ w
  refine ⟨τ, fun _ hw => ite_eq_left hw, ?_⟩
  intro jk mem
  simp only [nullifierGates, List.mem_cons, List.not_mem_nil, or_false] at mem
  rcases mem with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact constantGate (pp := Cert.parts) τ 2 160 668 55340232221128654848 rfl rfl
  · exact constantGate (pp := Cert.parts) τ 64 114 8980 242137788 rfl rfl
  · exact constantGate (pp := Cert.parts) τ 64 115 8981 73786976294838206464 rfl rfl
  · refine ⟨.blackBox (.poseidon2Permutation [.wit 8980, .wit 77, .wit 76, .wit 8981] [8982, 8983, 8984, 8985]), rfl, rfl, ?_⟩
    exact first
  · refine ⟨.assertZero ⟨[],[(1,9),(1,8982),(p-1,8986)],0⟩, rfl, ?_⟩
    change (0 + (1 * (σ 9).val + (1 * a.val + ((p-1) * nextLane.val + 0))) + 0) % p = 0
    simp only [Nat.one_mul, Nat.add_zero, Nat.zero_add]
    rw [← Nat.add_assoc, ← Nat.mod_add_mod ((σ 9).val + a.val) p ((p-1) * nextLane.val)]
    change (nextLane.val + (p-1) * nextLane.val) % p = 0
    rw [Nat.add_comm]
    have add := AcirLib.Gadgets.sub_mul_add nextLane.val (Nat.le_of_lt AcirLib.Gadgets.one_lt_p)
    simp only [Nat.one_mul] at add
    rw [add, Nat.mul_mod_right]
  · refine ⟨.blackBox (.poseidon2Permutation [.wit 8986, .wit 8983, .wit 8984, .wit 8985] [8987, 8988, 8989, 8990]), rfl, rfl, ?_⟩
    exact second
  · exact constantGate (pp := Cert.parts) τ 64 119 8991 3551547679 rfl rfl
  · refine ⟨.blackBox (.poseidon2Permutation [.wit 8991, .wit 7, .wit 8987, .wit 668] [8992, 8993, 8994, 8995]), rfl, rfl, ?_⟩
    exact inner
  · exact constantGate (pp := Cert.parts) τ 64 121 8996 57496191 rfl rfl
  · refine ⟨.blackBox (.poseidon2Permutation [.wit 8996, .wit 9, .wit 8992, .wit 668] [8997, 8998, 8999, 9000]), rfl, rfl, ?_⟩
    exact outer
  · refine ⟨.assertZero ⟨[],[(1,578),(p-1,8997)],0⟩, rfl, ?_⟩
    change (0 + (1 * (σ 578).val + ((p-1)*m.val + 0)) + 0) % p = 0
    simp only [Nat.one_mul, Nat.zero_add, Nat.add_zero, eq]
    rw [Nat.add_comm]
    have add := AcirLib.Gadgets.sub_mul_add m.val (Nat.le_of_lt AcirLib.Gadgets.one_lt_p)
    simp only [Nat.one_mul] at add
    rw [add, Nat.mul_mod_right]

end unprocessed_deposit_refund.properties
