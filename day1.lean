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


def isCorrect (f : Ids -> Nat) : Prop :=
  ∀ (ids : Ids) (n1 n2 n3 other : Nat),
  -- membership (excl. other!)
  n1 ∈ ids -> n2 ∈ ids -> n3 ∈ ids
  -- disjunctive
  -> n1 ≠ n2 -> n2 ≠ n3
  -- ids.count ascending
  -> n3 ≠ other -> ids.count n1 > ids.count n2 -> ids.count n2 > ids.count n3 -> ids.count n3 > ids.count other
  -> f ids = n1 * n2 * n3

theorem first_is_largest_after_sorting : ∀ (l : List A) (f : (A -> Nat)),
  sorted.length > 0 -> sorted = l.mergeSort (f · < f ·) -> sorted = first :: rest -> rest.all (f · < f first) := by
  sorry

theorem take_map : ∀ (l : List _),
  (l.take n).map mapper = (l.map mapper).take n := sorry

theorem solve_is_correct : isCorrect solve := by
  rw [isCorrect]
  intro ids n1 n2 n3 other mem1 mem2 mem3 eq1 eq2 eq3 asc1 asc2 asc3

  rw [solve]
  rw [take_map]

  generalize H_innerSortedByCounts : ((List.map (fun x => (x, Array.count x ids)) ids.toList.eraseDups).mergeSort fun a b => decide (a.snd > b.snd)) = inner

  rw [List.take.eq_def]
  split <;> try contradiction
  all_goals rename_i H_remaining _
  all_goals simp at H_remaining
  sorry -- contradiction because inner contains >=3 elements

  rw [List.take.eq_def]
  split <;> try contradiction
  all_goals simp at H_remaining
  sorry -- contradiction because inner contains >=3 elements

  rw [List.take.eq_def]
  split <;> try contradiction
  all_goals simp at H_remaining
  sorry -- contradiction because inner contains >=3 elements

  rw [List.take.eq_def]
  split <;> try contradiction
  clear H_remaining

  rename_i a1 _ _ a2 _ _ a3 _ _ _ _
  simp

  generalize H_noDups : ids.toList.eraseDups = idsNoDups

  rw [List.eraseDups] at H_noDups



  rename_i mapFsts _ _

  have top1 : a1 = n1 := by

    sorry

  have top2 : a2 = n2 := by
    sorry

  have top3 : a3 = n3 := by
    sorry


  rw [top1, top2, top3, Nat.mul_assoc]

end day1
