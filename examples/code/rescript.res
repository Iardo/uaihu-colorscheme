// comment
/* block comment */
/** Doc comment */
open Belt
module Dom = Webapi.Dom

let max_count = 10

type color =
  | Red
  | Green
  | Custom(int, int, int)

type person = {
  name: string,
  age: int,
  nickname: option<string>,
  @as("type") kind: string,
}

type rec tree<'a> =
  | Leaf
  | Node(tree<'a>, 'a, tree<'a>)

module type Speaker = {
  let speak: person => string
}

module Animal: Speaker = {
  let speak = person => `${person.name} says hello ${Int.toString(person.age + 1)}`
}

@module("fs") external read_file: (string, string) => string = "readFileSync"

@react.component
let make = (~title: string, ~count=3, ~on_select: option<int => unit>=?) => {
  let (items, set_items) = React.useState(() => ["a", "b", "c"])
  <div className="main" onClick={_ => set_items(prev => Array.concat(prev, ["x"]))}>
    <h1> {React.string(title)} </h1>
    {count > 1 ? <b> {React.string("Many")} </b> : React.null}
  </div>
}

let square = value => value * value

let rec factorial = n =>
  switch n {
  | 0 | 1 => 1
  | n if n > 1 => n * factorial(n - 1)
  | _ => raise(Not_found)
  }

let process = (items: array<int>) =>
  items
  ->Array.keep(n => mod(n, 2) == 0)
  ->Array.map(square)
  ->Array.reduce(0, (acc, n) => acc + n)

let () = {
  let person = {name: "Ada", age: 36, nickname: Some("A"), kind: "human"}
  let numbers = [1, 2, 3, 4]
  let ratio = 3.14e-2
  let letter = 'a'
  let hex = 0xFF
  let updated = {...person, age: 37}
  try {
    for i in 0 to max_count {
      if i mod 2 == 0 && person.age > 0 { Js.log(i) }
    }
    while false { () }
  } catch {
  | Not_found => Js.log("missing")
  | Js.Exn.Error(e) => Js.log(Js.Exn.message(e))
  }
  Js.log((numbers, ratio, letter, hex, updated, process(numbers)))
}
