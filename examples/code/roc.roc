app [main] { pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.19.0/Hj-J_zxz7V9YurCSTFcFdu6cQJie4guzsPMUi5kBYUk.tar.br" }

import pf.Stdout
import pf.Task exposing [Task]
import Json exposing [Json]

# Roc example
Shape : [Circle F64, Rect F64 F64]

Person : { name : Str, age : U32 }

Tree a : [Leaf, Node (Tree a) a (Tree a)]

Stack a := List a implements [Eq]

MAX_ITEMS = 0xFF

area : Shape -> F64
area = \shape ->
    when shape is
        Circle r -> 3.14159 * r * r
        Rect w h -> w * h

safe_div : I64, I64 -> Result I64 [DivByZero]
safe_div = \a, b ->
    if b == 0 then
        Err DivByZero
    else
        Ok (a // b)

size : Tree a -> U64
size = \tree ->
    when tree is
        Leaf -> 0
        Node left _ right -> size left + 1 + size right

main =
    ratio = 1.5e3
    flag = Bool.true
    greeting = "Hello, \"Roc\" $(Num.toStr MAX_ITEMS)\n"
    doubled = [1, 2, 3] |> List.map \x -> x * 2
    person = { name: "Ana", age: 30 }
    result =
        when safe_div 10 2 is
            Ok value -> Num.toStr value
            Err DivByZero -> "zero"
    dbg result
    expect List.len doubled == 3
    Stdout.line! "$(greeting) $(result) $(person.name)"
