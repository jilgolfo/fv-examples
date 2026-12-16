import crates.signal.proofs.satisfiability.Sample

namespace RLN.Signal

/-- signal · ∃ x ∈ X, w ∈ W. R(x,w)

The vector x holds signal point 5, external nullifier 9 and all three public
returns. The private vector w holds secret 42, limit 4, message ID 3, siblings
1 through 16 and alternating directions starting at zero. No assignment was fixed by the requester.
The lower relation of `crates.signal.transpile_acir_lean.Cert.program`
quantifies internal wires and any hint outputs inside R. Nargo solved the
[sample inputs](helper/global/Prover.toml). The kernel checked the
[assignment](Witness.lean) and [ABI values](Sample.lean). -/
theorem satisfiable : ∃ (x : Public) (w : Private), R .lower x w :=
  ⟨Sample.samplePublic, Sample.samplePrivate, Sample.valid⟩

end RLN.Signal
