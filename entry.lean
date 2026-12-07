import day1
import day2

def main : IO Unit := do
    let stdin <- IO.getStdin
    let stdout <- IO.getStdout
    let inputData <- stdin.readToEnd

    let parse := day2.parse
    let solve := day2.solve
    let solve2 := day2.solve2


    let parsedInput := parse inputData
    match parsedInput with
      | .ok parsedInput =>
        let result := solve parsedInput
        let result2 := solve2 parsedInput
        stdout.putStrLn s!"Result: {result} and {result2}"
      | .error e => stdout.putStrLn s!"Failed to parse input: {e}"
