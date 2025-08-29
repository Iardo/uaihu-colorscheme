# comment
#[ block
comment ]#
## Doc comment
import std/[strutils, sequtils, tables]
from std/math import sqrt

const MAX_COUNT = 10
let ratio = 3.14e-2
var counter = 0

type
  Color = enum
    Red, Green, Blue
  Animal = ref object of RootObj
    name: string
    age: int
  Point = tuple[x, y: float]

proc speak(animal: Animal): string {.inline.} =
  result = animal.name & " says hello"

func square(value: int): int =
  value * value

template twice(body: untyped) =
  body
  body

macro debug(argument: untyped): untyped =
  result = argument

iterator countdown(start: int): int =
  var current = start
  while current > 0:
    yield current
    dec current

proc process(items: seq[int]): int =
  let evens = items.filterIt(it mod 2 == 0)
  let text = "Value: " & $MAX_COUNT & "\n"
  let raw = r"raw \n string"
  let letter = 'a'
  let table = {"key": 1, "other": 2}.toTable
  for index, item in items:
    if item > 2 and not (index == 0) or item == 0:
      continue
    elif item == 5:
      break
    else:
      result += square(item)
  case result
  of 0: echo "zero"
  of 1..10: echo "small"
  else: echo text, raw, letter, table, evens
  try:
    raise newException(ValueError, "bad")
  except ValueError as error:
    echo error.msg
  finally:
    echo "done"
