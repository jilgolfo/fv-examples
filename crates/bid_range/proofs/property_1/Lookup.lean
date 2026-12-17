import crates.bid_range.proofs.satisfiability.Sample
import shared_proof_support.Execution

open Lampe OrderBand
namespace Bid

set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

theorem noShadow : "«bid_range-0.0.0::main»" ∉
    «std-1.0.0-beta.14».env.functions.map FunctionDecl.name := by
  decide +kernel

variable (p : Lampe.Prime) (f c b : U 64)

theorem lookup (final : State p) :
    Omni p «bid_range-0.0.0».env (∅ : State p)
      («bid_range-0.0.0::main».call h![] h![f, c, b]) (fun z => z = some (final, ())) ↔
    Omni p «bid_range-0.0.0».env (∅ : State p)
      ((«bid_range-0.0.0::main».fn.body (Tp.denote p) h![]).body h![f, c, b])
      (fun z => z = some (final, ())) := by
  constructor
  · intro step
    unfold FunctionDecl.call at step
    cases step with
    | callLambda he => cases he
    | callTrait he => cases he
    | callDecl he mem kinds ins outs body =>
      cases he
      change _ ∈ «bid_range-0.0.0::main» :: «std-1.0.0-beta.14».env.functions at mem
      rcases List.mem_cons.mp mem with eq | hm
      · cases eq
        exact body
      · have bad := List.mem_map_of_mem (f := FunctionDecl.name) hm
        exact (noShadow bad).elim
  · intro body
    apply Omni.callDecl («fn» := «bid_range-0.0.0::main».fn) rfl (List.Mem.head _) rfl rfl rfl
    exact body


end Bid
