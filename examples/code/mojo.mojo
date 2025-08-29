# comment
"""Docstring for the module."""
from memory import UnsafePointer
from collections import List, Dict

alias MAX_COUNT = 10

@value
struct Point:
    var x: Float64
    var y: Float64

    fn __init__(inout self, x: Float64 = 0.0, y: Float64 = 0.0):
        self.x = x
        self.y = y

    fn distance(self, other: Self) -> Float64:
        return ((self.x - other.x) ** 2 + (self.y - other.y) ** 2) ** 0.5

trait Speaker:
    fn speak(self) -> String: ...

struct Animal(Speaker):
    var name: String
    var age: Int

    fn __init__(inout self, owned name: String, age: Int = 0):
        self.name = name^
        self.age = age

    fn speak(self) -> String:
        return self.name + " says hello"

fn square[T: Intable](value: T) -> Int:
    return int(value) * int(value)

def process(items: List[Int]) raises -> Int:
    var total: Int = 0
    let text = "Value: " + str(MAX_COUNT)
    let ratio = 3.14e-2
    let numbers = List[Int](1, 2, 3, 4)
    for item in numbers:
        if item[] % 2 == 0 and total >= 0:
            total += square(item[])
        elif item[] == 3 or total is None:
            continue
        else:
            break

    @parameter
    for i in range(MAX_COUNT):
        total += i

    try:
        raise Error("bad")
    except e:
        print(e)
    finally:
        print(text)
    return total

fn main():
    var animal = Animal("Rex", 3)
    print(animal.speak(), 0xFF, 'c')
