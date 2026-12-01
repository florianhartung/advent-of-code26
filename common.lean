import Batteries.CodeAction

def harness {ParsedInput : Type} (parser: String -> Option ParsedInput) (solve: ParsedInput -> Nat): IO Unit := do
    let stdin <- IO.getStdin
    let stdout <- IO.getStdout
    let inputData <- stdin.readToEnd
    let parsedInput := (parser inputData)
    match parsedInput with
      | none => stdout.putStrLn "Failed to parse input"
      | some parsedInput =>
        let result := solve parsedInput
        do stdout.putStrLn s!"Result: {result}"
