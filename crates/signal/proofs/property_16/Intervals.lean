import crates.signal.proofs.property_8.Binding

/-! Inclusive intervals at the positions of §10. The memory at an opcode is
the result of the entire preceding prefix on the same assignment. -/
namespace RLN.Signal
open Acir AcirLib AcirLib.Shape crates.signal.transpile_acir_lean

def At (P : Program) (σ : Assignment) (m : Mem) (ops : List Opcode) (j : Nat) : Prop :=
  ∃ op, ops[j]? = some op ∧ Run .lower P σ (memAfter σ m (ops.take j)) [op]

theorem step_of_run {P σ m ops} (h : Run .lower P σ m ops) {j : Nat} (hj : j < ops.length) :
    At P σ m ops j := by
  have hj' := List.getElem?_eq_getElem hj
  have hr := run_at h hj'
  exact ⟨_, hj', (run_append_iff (a := [ops[j]]) (b := ops.drop (j+1))).mp hr |>.1⟩

theorem run_of_steps {P σ m ops} (h : ∀ j, j < List.length ops → At P σ m ops j) :
    Run .lower P σ m ops := by
  induction ops generalizing m with
  | nil => exact .nil
  | cons op ops ih =>
    obtain ⟨first,eq,ready⟩ := h 0 (by simp)
    change some op = some first at eq
    cases eq
    refine (run_append_iff (a := [op]) (b := ops)).mpr ⟨ready,ih ?_⟩
    intro j hj
    obtain ⟨x,eq,ok⟩ := h (j+1) (by simp [hj])
    exact ⟨x,eq,ok⟩

def Segment (σ : Assignment) (a b : Nat) : Prop :=
  ∀ j, a ≤ j → j ≤ b → At Cert.program σ [] main.opcodes j

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem op_count : main.opcodes.length = 6549 := by decide +kernel

theorem segment_of_run {σ : Assignment} (h : Cert.program.accepts .lower σ)
    (a b : Nat) (hb : b < 6549) : Segment σ a b := by
  intro j _ hj
  exact step_of_run ((entry_iff entry).mp h) (by rw [op_count]; omega)

def Q1 (σ : Assignment) := ∀ i : Fin 16, Segment σ (646+325*i.val) (653+325*i.val)
def Q2 (v : Public) (σ : Assignment) :=
  Segment σ 0 645 ∧ (∀ i : Fin 16, Segment σ (654+325*i.val) (970+325*i.val)) ∧
  Segment σ 6547 6547 ∧ σ 38 = v.root
def Q3 (w : Private) (σ : Assignment) :=
  Segment σ 5846 5856 ∧ σ 4429 = 0 ∧ σ 4430 = w.messageId
def Q4 (w : Private) (σ : Assignment) :=
  Segment σ 5857 5867 ∧ σ 4435 = 0 ∧ σ 4436 = w.userMessageLimit
def Q5 (w : Private) (σ : Assignment) :=
  Segment σ 5868 5871 ∧ σ 4441 = 0 ∧ (σ 4442).val = B + w.messageId.val - w.userMessageLimit.val
def Q6 (v : Public) (w : Private) (σ : Assignment) :=
  Segment σ 5872 6216 ∧ Segment σ 6546 6546 ∧ σ 4704 = slope v w ∧ σ 37 = v.y
def Q7 (v : Public) (w : Private) (σ : Assignment) :=
  Segment σ 6217 6545 ∧ Segment σ 6548 6548 ∧ σ 4704 = slope v w ∧ σ 39 = v.nullifier

def Joint (v : Public) (w : Private) (σ : Assignment) :=
  readPublic σ = v ∧ readPrivate σ = w ∧ Q1 σ ∧ Q2 v σ ∧ Q3 w σ ∧ Q4 w σ ∧
    Q5 w σ ∧ Q6 v w σ ∧ Q7 v w σ

def Execution (v : Public) (w : Private) (σ : Assignment) :=
  Cert.program.accepts .lower σ ∧ readPublic σ = v ∧ readPrivate σ = w

theorem execute {v : Public} {w : Private} {σ : Assignment} (h : Joint v w σ) : Execution v w σ := by
  obtain ⟨pub,priv,q1,q2,q3,q4,q5,q6,q7⟩ := h
  refine ⟨(entry_iff entry).mpr (run_of_steps ?_),pub,priv⟩
  intro j hj
  rw [op_count] at hj
  by_cases a : j ≤ 645
  · exact q2.1 j (by omega) a
  by_cases b : j ≤ 5845
  · let i : Fin 16 := ⟨(j-646)/325, by omega⟩
    have d : i.val = (j-646)/325 := rfl
    by_cases c : j ≤ 653+325*i.val
    · exact q1 i j (by omega) c
    · exact q2.2.1 i j (by omega) (by omega)
  by_cases c : j ≤ 5856
  · exact q3.1 j (by omega) c
  by_cases d : j ≤ 5867
  · exact q4.1 j (by omega) d
  by_cases e : j ≤ 5871
  · exact q5.1 j (by omega) e
  by_cases f : j ≤ 6216
  · exact q6.1 j (by omega) f
  by_cases g : j ≤ 6545
  · exact q7.1 j (by omega) g
  by_cases a6 : j = 6546
  · exact q6.2.1 j (by omega) (by omega)
  by_cases a7 : j = 6547
  · exact q2.2.2.1 j (by omega) (by omega)
  · exact q7.2.1 j (by omega) (by omega)

end RLN.Signal
