import crates.withdraw.proofs.satisfiability.Sample

namespace RLN.Withdraw

/-- withdraw · ∃ x ∈ X, w ∈ W. R(x,w)

The public pair x contains address 1234 and the commitment return. The private
vector w contains secret 42. No assignment was fixed by the requester.
The lower relation of `crates.withdraw.transpile_acir_lean.Cert.program`
quantifies internal wires and any hint outputs inside R. Nargo solved the
[sample inputs](helper/global/Prover.toml). The kernel checked the
[assignment](Witness.lean) and [ABI values](Sample.lean). -/
theorem satisfiable : ∃ (x : Public) (w : Private), R .lower x w :=
  ⟨Sample.samplePublic, Sample.samplePrivate, Sample.valid⟩

end RLN.Withdraw
