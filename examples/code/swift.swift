// comment
/// Doc comment
import Foundation
import SwiftUI

let MAX_COUNT = 10

enum Color: String, CaseIterable {
    case red = "red"
    case custom(r: Int, g: Int, b: Int)
}

protocol Speaker {
    func speak() -> String
}

struct Point {
    var x: Double
    var y: Double = 0.0
}

class Animal: Speaker {
    let name: String
    private(set) var age: Int
    static let kind = "animal"

    init(name: String, age: Int = 0) {
        self.name = name
        self.age = age
    }

    func speak() -> String {
        return "\(name) says hello \(age + 1)"
    }
}

extension Int {
    var squared: Int { self * self }
}

actor Counter {
    private var value = 0
    func increment() { value += 1 }
}

@MainActor
func fetch_value(input: String?) async throws -> Int {
    let numbers = [1, 2, 3, 4]
    let dictionary: [String: Any] = ["key": 1, "other": 2.5]
    let text = """
        multi-line "string"
        """
    let raw = #"raw \n string"#
    let ratio = 3.14e-2
    let hex = 0xFF
    let tuple = (name: "Ada", age: 36)
    var counter = 0

    guard let value = input, !value.isEmpty else { throw URLError(.badURL) }

    for item in numbers where item % 2 == 0 {
        if item > 2 && counter != 0 { continue }
        counter += item.squared
    }

    while counter > 0 { counter -= 50 }
    repeat { counter += 1 } while counter < 3

    do {
        try await Task.sleep(nanoseconds: 1_000)
    } catch let error as URLError {
        print(error.localizedDescription)
    }

    switch counter {
    case 0: print("zero")
    case 1...5: print("small")
    default: print(text, raw, ratio, hex, tuple, dictionary)
    }
    return numbers.map { $0 * 2 }.reduce(0, +)
}
