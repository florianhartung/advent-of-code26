import Batteries.CodeAction

namespace day1

-- def Ids {N : Nat} {_ : N >= 3} := Vector Nat N
abbrev Ids := Array Nat

def parseLine (line : String.Slice) : Except String Nat := (line.toNat?).elim (.error s!"Invalid number: `{line}`") .ok

def parse (inputData : String) : Except String Ids :=
  let cleaned := (inputData.lines.map (·.trimAscii)).filter (¬·.isEmpty)
  let parsed := (cleaned.mapM parseLine)
  parsed.toArray

def solve (inputData : Ids) : Nat :=
  let frequencies := inputData.toList.eraseDups.map (fun x => (x, inputData.count x))
  let sortedFrequencies := frequencies.mergeSort (fun a b => a.snd > b.snd)
  let topThree := (sortedFrequencies.take 3).map (·.fst)
  topThree.prod

def solve2 (inputData : Ids) : Nat :=
  let frequencies := inputData.toList.eraseDups.map (fun x => (x, inputData.count x))
  let sortedFrequencies := frequencies.mergeSort (fun a b => a.snd > b.snd)
  let bottomThree := (sortedFrequencies.reverse.take 3).map (·.fst)
  bottomThree.prod

end day1
