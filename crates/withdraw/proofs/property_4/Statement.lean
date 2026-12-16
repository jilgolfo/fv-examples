import crates.withdraw.transpile_acir_lean.ABI
import shared_proof_support.poseidon.Reference

/-! The supplied field-level commitment rule and the agent's stronger
interpretation of the public field as a canonical address. -/
namespace RLN.Withdraw
open Poseidon

def Canonical (x : Public) : Prop := x.address.val < 2 ^ 160

def FieldSpec (x : Public) (w : Private) : Prop := x.commitment = H1 w.identitySecret

def Ideal (x : Public) (w : Private) : Prop := Canonical x ∧ FieldSpec x w

end RLN.Withdraw

