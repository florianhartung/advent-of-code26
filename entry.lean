import day1

def main : IO Unit := do
    let stdin <- IO.getStdin
    let stdout <- IO.getStdout
    let inputData <- stdin.readToEnd
    let parsedInput := (day1.parse inputData)
    match parsedInput with
      | .ok parsedInput =>
        let result := day1.solve2 parsedInput
        stdout.putStrLn s!"Result: {result}"
      | .error e => stdout.putStrLn s!"Failed to parse input: {e}"
