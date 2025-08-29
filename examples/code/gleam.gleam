//// Module comment
/// Doc comment
// comment
import gleam/io
import gleam/list
import gleam/int.{to_string}
import gleam/option.{type Option, None, Some}

const max_count = 10
const greeting = "Hello, \"world\"\n"

pub type Color {
  Red
  Green
  Custom(r: Int, g: Int, b: Int)
}

pub type Person {
  Person(name: String, age: Int, nickname: Option(String))
}

pub opaque type Counter {
  Counter(value: Int)
}

type Pair(a, b) =
  #(a, b)

pub fn square(value: Int) -> Int {
  value * value
}

fn classify(n: Int) -> String {
  case n {
    0 -> "zero"
    n if n < 0 -> "negative"
    1 | 2 | 3 -> "small"
    _ -> "large"
  }
}

pub fn process(items: List(Int)) -> Result(Int, String) {
  let evens =
    items
    |> list.filter(fn(n) { n % 2 == 0 })
    |> list.map(square)
  let total = list.fold(evens, 0, fn(acc, n) { acc + n })
  let ratio = 3.14e-2
  let hex = 0xFF
  let bits = <<1, 2:size(8), "text":utf8>>
  let person = Person(name: "Ada", age: 36, nickname: Some("A"))
  let Person(name: name, ..) = person

  use value <- result.try(Ok(total))
  assert Ok(_) = Ok(1)

  case person.nickname {
    Some(nick) if total > max_count -> Ok(total + string.length(nick))
    Some(_) | None -> Error("bad")
  }
}

pub fn main() {
  io.println(greeting <> to_string(square(max_count)))
  let assert [first, ..rest] = [1, 2, 3]
  todo as "not implemented"
}
