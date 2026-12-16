import crates.signal.transpile_acir_lean.Cert

/-! Binding of the signal ABI. R(x,w) fixes every public and private ABI value.
In particular, the full field values of the path indices and counters are in w. -/
namespace RLN.Signal
open Acir crates.signal.transpile_acir_lean

abbrev F := Fin p
structure Public where
  x : F
  externalNullifier : F
  y : F
  root : F
  nullifier : F
structure Private where
  identitySecret : F
  userMessageLimit : F
  messageId : F
  siblings : Fin 16 → F
  pathIndices : Fin 16 → F

def identity_secret (σ : Assignment) : F := σ 0
def user_message_limit (σ : Assignment) : F := σ 1
def message_id (σ : Assignment) : F := σ 2
def siblings (σ : Assignment) (i : Fin 16) : F := σ (3 + i.val)
def path_indices (σ : Assignment) (i : Fin 16) : F := σ (19 + i.val)
def x (σ : Assignment) : F := σ 35
def external_nullifier (σ : Assignment) : F := σ 36
def y (σ : Assignment) : F := σ 37
def root (σ : Assignment) : F := σ 38
def nullifier (σ : Assignment) : F := σ 39

def readPublic (σ : Assignment) : Public :=
  ⟨x σ, external_nullifier σ, y σ, root σ, nullifier σ⟩
def readPrivate (σ : Assignment) : Private :=
  ⟨identity_secret σ, user_message_limit σ, message_id σ, siblings σ, path_indices σ⟩
def Public.vector (v : Public) : List Nat :=
  [v.x.val, v.externalNullifier.val, v.y.val, v.root.val, v.nullifier.val]

noncomputable abbrev main := Cert.f0.circuit
theorem entry : Cert.program.functions[0]? = some main := rfl
theorem public_layout : main.publicParams = [35, 36] := rfl
theorem private_layout : main.privateParams =
    [0, 1, 2] ++ (List.range 16).map (3 + ·) ++ (List.range 16).map (19 + ·) := rfl
theorem return_layout : main.returnValues = [37, 38, 39] := rfl
theorem public_vector (σ : Assignment) :
    main.publicInputs σ = (readPublic σ).vector := rfl

def R (s : Side) (v : Public) (w : Private) : Prop :=
  ∃ σ, Program.accepts s Cert.program σ ∧ readPublic σ = v ∧ readPrivate σ = w

end RLN.Signal
