// comment
/* block comment /* nested */ */
import "random" for Random
import "io" for File as FileHandle

var MAX_COUNT = 10

class Animal {
  construct new(name, age) {
    _name = name
    _age = age
  }

  name { _name }
  age { _age }
  age=(value) { _age = value }

  static create(name) { Animal.new(name, 0) }

  speak() { "%(_name) says hello %(_age + 1)" }

  +(other) { Animal.new(_name + other.name, _age + other.age) }
  [index] { _name[index] }
  foreign native_call(value)
}

class Dog is Animal {
  construct new(name) {
    super(name, 0)
  }

  speak() { super.speak().toUpperCase }
}

var square = Fn.new { |value| value * value }

var numbers = [1, 2, 3, 4]
var map = {"key": "value", "other": 2.5, "hex": 0xFF}
var evens = numbers.where { |n| n % 2 == 0 }.map { |n| square.call(n) }.toList
var text = "Value: %(MAX_COUNT) \"quoted\" \n"
var raw = """
multi-line
raw string
"""
var ratio = 3.14e-2
var range = 1..MAX_COUNT
var nothing = null

for (item in numbers) {
  if (item > 2 && nothing == null) {
    continue
  } else if (item == 3 || !text.isEmpty) {
    break
  } else {
    System.print(item)
  }
}

var counter = 0
while (counter < MAX_COUNT) {
  counter = counter + 1
}

var fiber = Fiber.new {
  Fiber.yield(1)
  Fiber.abort("bad")
}
var error = fiber.try()

System.print("%(Dog.new("Rex").speak()) %(evens) %(range) %(raw) %(ratio) %(error)")
