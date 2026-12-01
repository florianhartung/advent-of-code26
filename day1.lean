import Batteries.CodeAction
import common

def Ids {N : Nat} {_ : N >= 3} := Vector Nat N


def parse (inputData : String) : Ids := sorry

def solve (inputData : Ids) : Nat := sorry

def main : IO Unit := harness parse solve
