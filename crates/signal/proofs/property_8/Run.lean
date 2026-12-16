import crates.signal.proofs.property_1.Selector

/-!
Semantic decomposition of the reconstructed opcode list. Each memory read
uses the actual memory state. The remaining segments are arithmetic, range
checks and hints, all of which have the same meaning on the two sides.
-/
namespace RLN.Signal
open Acir AcirLib.Shape

def plain : Opcode → Bool
  | .assertZero _ | .brilligCall .. | .blackBox (.range ..) => true
  | _ => false

theorem plain_step {s P σ mem} {op : Opcode} {os : List Opcode} (h : plain op) :
    Run s P σ mem (op :: os) ↔ OpHolds .lower σ op ∧ Run s P σ mem os := by
  cases op <;> try contradiction
  case assertZero => exact assert_run
  case brilligCall =>
    constructor
    · intro hr; cases hr; exact ⟨trivial,by assumption⟩
    · exact fun ⟨_,hr⟩ => .brilligCall hr
  case blackBox b =>
    cases b <;> try contradiction
    constructor
    · intro hr; cases hr with | blackBox h1 h2 => exact ⟨h1,h2⟩
    · exact fun ⟨h1,h2⟩ => .blackBox h1 h2

theorem plain_run {s P σ mem} {a : List Opcode} (h : a.all plain) (rest : List Opcode) :
    Run s P σ mem (a ++ rest) ↔ Holds .lower a σ ∧ Run s P σ mem rest := by
  induction a with
  | nil => simp [Holds]
  | cons op a ih =>
    rw [List.all_cons, Bool.and_eq_true] at h
    rw [List.cons_append, plain_step h.1, ih h.2, Holds, and_assoc]

theorem call_plain (b : Call) : b.ops.all plain := by
  rw [Call.ops, List.all_eq_true]
  intro op h
  obtain ⟨e, _, rfl⟩ := List.mem_map.mp h
  rfl

theorem front_plain (b : Call) : (front b).all plain := by
  rw [List.all_eq_true]
  exact fun op h => List.all_eq_true.mp (call_plain b) op (List.mem_of_mem_take h)

theorem back_plain (b : Call) : (back b).all plain := by
  rw [List.all_eq_true]
  exact fun op h => List.all_eq_true.mp (call_plain b) op (List.mem_of_mem_drop h)

theorem split_call (b : Call) (σ : Assignment) :
    b.holds σ ↔ Holds .lower (front b) σ ∧ Holds .lower (back b) σ := by
  have h := b.run (s := .lower) (P := default) (σ := σ) (mem := []) []
  rw [plain_run (call_plain b)] at h
  rw [← holds_append, front, back, List.take_append_drop]
  exact ⟨fun hb => (h.mpr ⟨hb,.nil⟩).1, fun hs => (h.mp ⟨hs,.nil⟩).1⟩

theorem stage_run {s P σ mem} (i : Nat) (rest : List Opcode) :
    Run s P σ mem (stage i ++ rest) ↔
    ((prev i).holds σ ∧ Choice i σ) ∧ Run s P σ (afterRead mem i σ) rest := by
  simp only [stage, List.append_assoc]
  rw [plain_run (front_plain _), hint_run, plain_run (back_plain _), reads_run, split_call, Choice]
  exact ⟨fun ⟨a,b,c,d,e⟩ => ⟨⟨⟨a,c⟩,b,d⟩,e⟩, fun ⟨⟨⟨a,c⟩,b,d⟩,e⟩ => ⟨a,b,c,d,e⟩⟩

theorem levels_run {s P σ} (n : Nat) {rest : List Opcode} {R : Prop}
    (tail : ∀ mem, Run s P σ mem rest ↔ R) (mem : Mem) :
    Run s P σ mem (levels n ++ rest) ↔
    (∀ i, i < n → (prev i).holds σ ∧ Choice i σ) ∧ R := by
  induction n generalizing rest R with
  | zero => simp [levels, tail]
  | succ n ih =>
    have inner : ∀ m, Run s P σ m (stage n ++ rest) ↔ ((prev n).holds σ ∧ Choice n σ) ∧ R :=
      fun m => (stage_run n rest).trans (and_congr_right (fun _ => tail _))
    have step : levels (n+1) = levels n ++ stage n := by
      simp [levels, List.range_succ, List.flatMap_append]
    rw [step, List.append_assoc, ih inner, Nat.forall_lt_succ_right]
    simp only [and_assoc]

def Counters (σ : Assignment) : Prop := Holds .lower compareOps σ

def Finish (σ : Assignment) : Prop :=
  (level 15).holds σ ∧ Counters σ ∧ slopeCall.holds σ ∧ nullCall.holds σ ∧ shareExpr.eval σ = 0

theorem combine_end {a b c d e f g : Prop} :
    a ∧ b ∧ c ∧ d ∧ e ∧ f ∧ g ↔ (a ∧ f) ∧ b ∧ c ∧ (d ∧ g) ∧ e := by
  grind

theorem finish_run {s P σ} (mem : Mem) : Run s P σ mem finish ↔ Finish σ := by
  have plain_cmp : compareOps.all plain := by decide +kernel
  have end_nil : Run s P σ mem [] ↔ True := ⟨fun _ => trivial, fun _ => .nil⟩
  rw [← List.append_nil finish]
  simp only [finish, List.append_assoc]
  rw [plain_run (front_plain _), plain_run plain_cmp, Call.run, plain_run (front_plain _),
    List.singleton_append, assert_run, plain_run (back_plain _), plain_run (back_plain _),
    end_nil, and_true, Finish, split_call (level 15), split_call nullCall, Counters]
  exact combine_end

def Path (σ : Assignment) := ∀ i : Fin 16, Choice i.val σ ∧ (level i.val).holds σ

def SignalChecks (σ : Assignment) :=
  identityCall.holds σ ∧ leafCall.holds σ ∧ Path σ ∧ Counters σ ∧
  slopeCall.holds σ ∧ nullCall.holds σ ∧ shareExpr.eval σ = 0

theorem code_run (s : Side) (P : Program) (σ : Assignment) :
    Run s P σ [] code ↔ SignalChecks σ := by
  rw [code, List.append_assoc, Call.run, levels_run 16 finish_run]
  constructor
  · rintro ⟨a, stages, last, tail⟩
    refine ⟨a, (stages 0 (by decide)).1, fun i => ⟨(stages _ i.isLt).2,?_⟩, tail⟩
    by_cases h : i.val = 15
    · rw [h]; exact last
    · exact (stages (i.val+1) (by omega)).1
  · rintro ⟨a, b, path, tail⟩
    refine ⟨a, ?_, (path ⟨15,by decide⟩).2, tail⟩
    intro i hi
    refine ⟨?_,(path ⟨i,hi⟩).1⟩
    cases i with
    | zero => exact b
    | succ i => exact (path ⟨i,by omega⟩).2

end RLN.Signal
