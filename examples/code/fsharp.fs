// comment
(* block comment *)
/// XML doc comment
module Example.Main

open System
open System.Collections.Generic

[<Literal>]
let MAX_COUNT = 10

type Color =
    | Red
    | Green
    | Custom of r: int * g: int * b: int

type Person =
    { Name: string
      Age: int }

type IGreeter =
    abstract Greet: string -> string

type Animal(name: string, age: int) =
    let mutable counter = 0
    member this.Name = name
    member val Age = age with get, set
    member this.Speak() =
        counter <- counter + 1
        sprintf "%s says hello %d" name counter
    interface IGreeter with
        member _.Greet(other) = $"Hi {other}, I am {name}"

let square value = value * value

let rec factorial n =
    match n with
    | 0 | 1 -> 1
    | n when n > 1 -> n * factorial (n - 1)
    | _ -> failwith "negative"

let process (items: int list) =
    items
    |> List.filter (fun n -> n % 2 = 0)
    |> List.map square
    |> List.sum

let run () =
    let text = """triple "quoted" string"""
    let ratio = 3.14f
    let letter = 'a'
    let tuple = (1, "two", 3.0)
    let numbers = [ for i in 1..MAX_COUNT -> i * 2 ]
    let maybe: int option = Some 29
    try
        match maybe with
        | Some value when value > 5 -> printfn "%d %s" value text
        | Some _ | None -> ()
    with
    | :? ArgumentException as ex -> printfn "%s" ex.Message
    async { do! Async.Sleep 100 } |> Async.RunSynchronously
