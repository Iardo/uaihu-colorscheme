// comment
/* block comment */
module main

import os
import math { sqrt }

const max_count = 10

enum Color {
	red
	green
	blue
}

struct Point {
	x f64
	y f64 = 0.0
}

struct Animal {
mut:
	age int
pub:
	name string
}

interface Speaker {
	speak() string
}

fn (a Animal) speak() string {
	return '${a.name} says hello ${a.age + 1}'
}

fn (mut a Animal) birthday() {
	a.age++
}

fn square[T](value T) T {
	return value * value
}

fn divide(a f64, b f64) !f64 {
	if b == 0.0 {
		return error('division by zero')
	}
	return a / b
}

fn main() {
	mut animal := Animal{
		name: 'Rex'
		age: 3
	}
	numbers := [1, 2, 3, 4]
	evens := numbers.filter(it % 2 == 0)
	text := r'raw \n string'
	letter := `a`
	ratio := 3.14e-2
	hex := 0xFF
	map_values := {
		'key': 1
		'other': 2
	}
	mut counter := 0

	for index, item in numbers {
		if item > 2 && counter != 0 {
			continue
		} else if item == 3 || index == 0 {
			break
		}
		counter += square(item)
	}

	for counter < max_count {
		counter++
	}

	result := divide(1, 0) or { 0.0 }
	match counter {
		0 { println('zero') }
		1...5 { println('small') }
		else { println('${text} ${letter} ${ratio} ${hex} ${map_values} ${evens} ${result}') }
	}
	spawn animal.birthday()
	defer { println(animal.speak()) }
}
