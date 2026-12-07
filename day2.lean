import Batteries.CodeAction

namespace day2

inductive Instruction : Type
| r
| o
| y
| g
| b
| v
-- | intro (n : Nat) {H : n < 6} : Instruction

abbrev Instruction.toNat : Instruction -> Nat
| .r => 6
| .o => 1
| .y => 2
| .g => 3
| .b => 4
| .v => 5

abbrev Program := List Instruction

def parse (inputData : String) : Except String Program := do
  let mapper := fun c => match c with
    | 'r' => Except.ok .r
    | 'o' => Except.ok .o
    | 'y' => Except.ok .y
    | 'g' => Except.ok .g
    | 'b' => Except.ok .b
    | 'v' => Except.ok .v
    | other => Except.error s!"Invalid instruction `{other}`"
  (inputData.chars.mapM mapper).toList

def solve (program : Program) : Nat :=
  let inner := fun location instruction =>
    let distance := (((instruction.toNat + 6) - (location % 6)) % 6)
    location + if distance == 0 then 6 else distance
  program.foldl inner 0

#eval solve (parse "obbvb").toOption.get! -- 16
#eval solve (parse "roygbv").toOption.get! -- 11
#eval solve (parse "vbgyor").toOption.get! -- 30
#eval solve (parse "vvvvvv").toOption.get! -- 35

def solve2 (inputData : Ids) : Nat := 0

def isCorrect (f : Ids -> Nat) : Prop := sorry

end day2
