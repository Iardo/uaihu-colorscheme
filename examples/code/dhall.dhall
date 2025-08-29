-- comment
{- block comment {- nested -} -}
let MAX_COUNT = 10

let Role = < Admin | Editor : Natural | Viewer >

let Person = { name : Text, age : Natural, tags : List Text, nickname : Optional Text }

let square = \(value : Natural) -> value * value

let greet =
      \(name : Text) ->
        ''
        Hello, ${name}!
        Multi-line "text"
        ''

let people : List Person =
      [ { name = "Ada", age = 36, tags = [ "a", "b" ], nickname = Some "A" }
      , { name = "Linus", age = 54, tags = [] : List Text, nickname = None Text }
      ]

let Prelude = https://prelude.dhall-lang.org/package.dhall sha256:1234567890abcdef

let names = Prelude.List.map Person Text (\(p : Person) -> p.name) people

in  { greeting = greet "World"
    , total = square MAX_COUNT + 0x0F
    , ratio = 3.14e-2
    , delta = -5
    , role = Role.Editor 3
    , enabled = if True && (False || True) then "yes" else "no"
    , names
    , merged = merge { Admin = 0, Editor = \(n : Natural) -> n, Viewer = 1 } Role.Viewer
    , path = ./local/config.dhall
    , env = env:HOME as Text
    }
