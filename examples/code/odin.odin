// comment
/* block comment /* nested */ */
package main

import "core:fmt"
import "core:strings"
import rl "vendor:raylib"

MAX_COUNT :: 10
GREETING :: "Hello, \"world\"\n"
RATIO :: 3.14e-2

Color :: enum u8 {
	Red,
	Green = 5,
	Blue,
}

Point :: struct {
	x, y: f32,
	tag:  string `json:"tag"`,
}

Shape :: union {
	Circle,
	Rectangle,
}

Circle :: struct { radius: f32 }
Rectangle :: struct { width, height: f32 }

Flags :: bit_set[Color]

square :: proc(value: int) -> int {
	return value * value
}

divide :: proc(a, b: f64) -> (result: f64, ok: bool) #optional_ok {
	if b == 0 do return 0, false
	return a / b, true
}

generic_max :: proc(a, b: $T) -> T where intrinsics.type_is_numeric(T) {
	return a if a > b else b
}

@(private)
helper :: proc "contextless" () {}

main :: proc() {
	numbers := [?]int{1, 2, 3, 4}
	text := `raw "string"`
	letter := 'a'
	hex := 0xFF
	map_values := map[string]int{"key" = 1, "other" = 2}
	pointer: ^Point = new(Point)
	defer free(pointer)
	counter: int

	for item, index in numbers {
		if item > 2 && pointer != nil {
			continue
		} else if item == 3 || index == 0 {
			break
		}
		counter += square(item)
	}

	for counter < MAX_COUNT {
		counter += 1
	}

	switch counter {
	case 0:
		fmt.println("zero")
	case 1..=5:
		fmt.println("small")
	case:
		fmt.printf("%s %c %v %v\n", text, letter, hex, map_values)
	}

	if result, ok := divide(1, 0); !ok {
		fmt.eprintln("division by zero", result)
	}
	#assert(MAX_COUNT > 0)
}
