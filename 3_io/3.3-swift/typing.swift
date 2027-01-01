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

let phrase = "Я учу Swift"
print("Набери фразу: \(phrase)")
let start = Date()
let answer = readLine()!
let seconds = Date().timeIntervalSince(start)

let speed = Double(answer.count) * 60 / seconds
let errors = countErrors(phrase, answer)
let result = "Скорость: \(Int(speed)) зн/мин, ошибок: \(errors)"
print(result)

let path = CommandLine.arguments[1]
if !FileManager.default.fileExists(atPath: path) {
    FileManager.default.createFile(atPath: path, contents: nil)
}
let file = FileHandle(forWritingAtPath: path)!
try file.seekToEnd()
try file.write(contentsOf: Data((result + "\n").utf8))
try file.close()
