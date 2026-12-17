import crates.price_band.proofs.satisfiability.Sample
import shared_proof_support.Execution

open Lampe OrderBand
namespace Price

set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

theorem noShadow : "«price_band-0.0.0::main»" ∉
    «std-1.0.0-beta.14».env.functions.map FunctionDecl.name := by
  decide +kernel

variable (p : Lampe.Prime) (r a k v d m s : U 32)

theorem lookup (final : State p) :
    Omni p «price_band-0.0.0».env (∅ : State p)
      («price_band-0.0.0::main».call h![] h![r, a, k, v, d, m, s]) (fun z => z = some (final, ())) ↔
    Omni p «price_band-0.0.0».env (∅ : State p)
      ((«price_band-0.0.0::main».fn.body (Tp.denote p) h![]).body h![r, a, k, v, d, m, s])
      (fun z => z = some (final, ())) := by
  constructor
  · intro step
    unfold FunctionDecl.call at step
    cases step with
    | callLambda he => cases he
    | callTrait he => cases he
    | callDecl he mem kinds ins outs body =>
      cases he
      change _ ∈ «price_band-0.0.0::main» :: «std-1.0.0-beta.14».env.functions at mem
      rcases List.mem_cons.mp mem with eq | hm
      · cases eq
        exact body
      · have bad := List.mem_map_of_mem (f := FunctionDecl.name) hm
        exact (noShadow bad).elim
  · intro body
    apply Omni.callDecl («fn» := «price_band-0.0.0::main».fn) rfl (List.Mem.head _) rfl rfl rfl
    exact body


end Price
