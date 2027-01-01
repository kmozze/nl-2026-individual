import Foundation

func countErrors(_ phrase: String, _ answer: String) -> Int {
    let expected = Array(phrase)
    let typed = Array(answer)
    var errors = abs(expected.count - typed.count)
    let length = min(expected.count, typed.count)
    for i in 0..<length {
        if expected[i] != typed[i] {
            errors += 1
        }
    }
    return errors
}

let phrasePath = CommandLine.arguments[1]
let text = try String(contentsOfFile: phrasePath, encoding: .utf8)
let phrase = text.trimmingCharacters(in: .newlines)
print("Фраза: \(phrase)")
print("Нажми Enter, чтобы начать набор.")
_ = readLine()

let start = Date()
let answer = readLine()!
let seconds = Date().timeIntervalSince(start)

let speed = Double(answer.count) * 60 / max(seconds, 0.001)
let errors = countErrors(phrase, answer)
let result = "Скорость: \(Int(speed)) зн/мин, ошибок: \(errors)"
print(result)

let resultsPath = "results.txt"
if !FileManager.default.fileExists(atPath: resultsPath) {
    FileManager.default.createFile(atPath: resultsPath, contents: nil)
}
let file = FileHandle(forWritingAtPath: resultsPath)!
try file.seekToEnd()
try file.write(contentsOf: Data((result + "\n").utf8))
try file.close()
