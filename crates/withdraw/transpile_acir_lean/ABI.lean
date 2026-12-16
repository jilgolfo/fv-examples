import crates.withdraw.transpile_acir_lean.Cert

/-! Binding of the withdrawal ABI. R(x,w) fixes the public pair and private secret,
leaving the intermediate wires existentially quantified. -/
namespace RLN.Withdraw
open Acir crates.withdraw.transpile_acir_lean

abbrev F := Fin p
structure Public where
  address : F
  commitment : F
structure Private where
  identitySecret : F

def identity_secret (σ : Assignment) : F := σ 0
def _address (σ : Assignment) : F := σ 1
def result (σ : Assignment) : F := σ 2

def readPublic (σ : Assignment) : Public := ⟨_address σ, result σ⟩
def readPrivate (σ : Assignment) : Private := ⟨identity_secret σ⟩
def Public.vector (x : Public) : List Nat := [x.address.val, x.commitment.val]

noncomputable abbrev main := Cert.f0.circuit
theorem entry : Cert.program.functions[0]? = some main := rfl
theorem public_layout : main.publicParams = [1] := rfl
theorem private_layout : main.privateParams = [0] := rfl
theorem return_layout : main.returnValues = [2] := rfl
theorem public_vector (σ : Assignment) :
    main.publicInputs σ = (readPublic σ).vector := rfl

def R (s : Side) (x : Public) (w : Private) : Prop :=
  ∃ σ, Program.accepts s Cert.program σ ∧ readPublic σ = x ∧ readPrivate σ = w

end RLN.Withdraw
