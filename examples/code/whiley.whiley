// Whiley example
package example

import std::ascii
import std::io

type nat is (int n) where n >= 0
type Point is {int x, int y}
type Shape is Circle | Rect

type Circle is {int radius} where radius > 0
type Rect is {int width, int height}

constant MAX_ITEMS is 0xFF
constant GREETING is "Hello \"Whiley\"\n"

function max(int x, int y) -> (int r)
// Ensure return not smaller than parameters
ensures (r >= x) && (r >= y)
// Ensure a parameter returned
ensures (r == x) || (r == y):
    if x >= y:
        return x
    else:
        return y

function sum(int[] items) -> (int r)
requires |items| > 0
ensures r >= 0:
    int total = 0
    int i = 0
    while i < |items|
    where i >= 0 && i <= |items|:
        total = total + items[i]
        i = i + 1
    return total

function area(Shape s) -> (int r):
    if s is Circle:
        return 3 * s.radius * s.radius
    else:
        return s.width * s.height

public method main(ascii::string[] args):
    bool flag = true
    byte b = 0b00001111
    int[] xs = [1, 2, 3]
    Point p = {x: 1, y: 2}
    assert max(1, 2) == 2
    assume |xs| == 3
    for x in xs:
        if x == 2:
            continue
        io::println(x)
    switch p.x:
        case 1:
            io::println("one")
        default:
            io::println("other")
