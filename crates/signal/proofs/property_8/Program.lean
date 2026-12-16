import crates.signal.proofs.property_8.Wiring
import AcirLib.Gadgets.TruncField

/-!
Reconstruct the physical order, including all hints. The last equation of
each node hash follows the next equality flag. The final two hash outputs
are delayed until after the share equation.
-/
namespace RLN.Signal
open Acir AcirLib.Gadgets

def front (b : Call) := b.ops.take (b.ops.length - 1)
def back (b : Call) := b.ops.drop (b.ops.length - 1)

def hints (i : Nat) : List Opcode :=
  [.brilligCall 0 [.single ⟨[], [(1,19+i)], p-1⟩] [.simple (invWire i)] ⟨[], [], 1⟩,
   .assertZero ⟨[(1,19+i,invWire i)], [(p-1,invWire i),(1,flag i)], p-1⟩,
   .assertZero ⟨[(1,19+i,flag i)], [(p-1,flag i)], 0⟩]

def reads (i : Nat) : List Opcode :=
  [.memoryInit i [node i,3+i] .memory,
   .memoryOp i false (flag i) (left i),
   .assertZero ⟨[], [(p-1,flag i), (p-1,other i)], 1⟩,
   .memoryOp i false (other i) (right i)]

def stage (i : Nat) : List Opcode :=
  front (prev i) ++ hints i ++ back (prev i) ++ reads i

def levels (n : Nat) : List Opcode := (List.range n).flatMap stage

def K : Nat := p / B
def C : Nat := B - (p % B)

def castOps (x q : Nat) : List Opcode :=
  truncFieldWide 1 0 32 254 K C 32 x q (q+1) (q+2) (q+3) (q+4) (q+5)

def lessOps : List Opcode :=
  [.brilligCall 1 [.single ⟨[], [(1,4430), (p-1,4436)], B⟩, .single ⟨[], [], B⟩]
     [.simple 4441, .simple 4442] ⟨[], [], 1⟩,
   .blackBox (.range (.wit 4442) 32),
   .assertZero ⟨[], [(1,4430), (p-1,4436), (p-B,4441), (p-1,4442)], B⟩,
   .assertZero ⟨[], [(p-1,4441)], 0⟩]

def compareOps := castOps 2 4429 ++ castOps 1 4435 ++ lessOps

def shareExpr : Expr := ⟨[(p-1,35,4704)], [(p-1,0),(1,37)], 0⟩

def finish : List Opcode :=
  front (level 15) ++ compareOps ++ slopeCall.ops ++ front nullCall ++
    [.assertZero shareExpr] ++ back (level 15) ++ back nullCall

def code := identityCall.ops ++ levels 16 ++ finish

end RLN.Signal
