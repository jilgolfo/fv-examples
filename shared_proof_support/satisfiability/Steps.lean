import Lampe
open Lampe
namespace OrderBand
variable {p : Prime} {g : Env} {s : State p} {a b : Tp}

theorem chain {e : Expr (Tp.denote p) a} {k : Tp.denote p a → Expr (Tp.denote p) b}
    {v : Tp.denote p a} {Q}
    (firstStep : Omni p g s e (fun r => r = some (s,v)))
    (rest : Omni p g s (k v) Q) : Omni p g s (.letIn e k) Q := by
  apply Omni.letIn firstStep
  · intro _ _ h
    cases h
    exact rest
  · intro h
    cases h

end OrderBand
