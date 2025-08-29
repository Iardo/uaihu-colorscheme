// Koka example
module example

import std/num/float64
import std/text/regex

pub alias point = (float64, float64)

pub type shape
  Circle(radius : float64)
  Rect(width : float64, height : float64)

pub value struct person
  name : string
  age : int

pub effect ask
  ctl ask() : int

pub effect fun log(message : string) : ()

pub fun area(s : shape) : float64
  match s
    Circle(r) -> pi * r * r
    Rect(w, h) -> w * h

fun safe_div(a : int, b : int) : exn int
  if b == 0 then throw("division by zero") else a / b

fun fib(n : int) : div int
  if n <= 1 then n else fib(n - 1) + fib(n - 2)

fun main() : console ()
  val max_items = 0xFF
  val ratio = 1.5e3
  val flag = True
  val greeting = "Hello \"Koka\"\n"
  val letter = 'k'
  val xs = [1, 2, 3].map(fn(x) x * 2)
  with handler
    ctl ask() resume(42)
  val answer = ask()
  var counter := 0
  counter := counter + 1
  match safe_div(10, 2).try
    Ok(v) -> println("ok: " ++ v.show)
    Error(e) -> println(e.message)
  xs.foreach(fn(x) println(x.show))
