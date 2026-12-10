import frozen_deposits_refund.transpile_acir_lean.ABI
import frozen_deposits_refund.transpile_acir_lean.Names

namespace frozen_deposits_refund.proofs.satisfiability

open Acir frozen_deposits_refund.transpile_acir_lean

/-- Canonical field representatives in the public ABI including its return. -/
def X (x : List (Fin p)) : Prop := x.length = Names.length

/-- All private ABI parameters, flattened in parameter order. -/
def W (w : List (Fin p)) : Prop := w.length = 993

/-- An internal assignment satisfying every constraint of the certified program yields these ABI values. -/
def R (side : Side) (x w : List (Fin p)) : Prop :=
  ∃ σ : Assignment, Cert.program.accepts side σ ∧
    (ABI.publicParams ++ ABI.returnValues).map σ = x ∧ ABI.privateParams.map σ = w

end frozen_deposits_refund.proofs.satisfiability
