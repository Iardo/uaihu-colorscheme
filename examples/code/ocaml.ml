(* comment *)
(** Doc comment *)
open Printf
module StringMap = Map.Make (String)

let max_count = 10

type color = Red | Green | Custom of int * int * int

type person = { name : string; mutable age : int }

type 'a tree = Leaf | Node of 'a tree * 'a * 'a tree

exception Bad_input of string

module type Speaker = sig
  val speak : person -> string
end

module Animal : Speaker = struct
  let speak person = sprintf "%s says hello" person.name
end

let square value = value * value

let rec factorial = function
  | 0 | 1 -> 1
  | n when n > 1 -> n * factorial (n - 1)
  | _ -> raise (Bad_input "negative")

let process items =
  items
  |> List.filter (fun n -> n mod 2 = 0)
  |> List.map square
  |> List.fold_left ( + ) 0

let () =
  let person = { name = "Ada"; age = 36 } in
  let numbers = [ 1; 2; 3; 4 ] in
  let ratio = 3.14e-2 in
  let letter = 'a' in
  let text = "double \"quoted\"\n" in
  let tuple = (1, "two", 3.0) in
  person.age <- person.age + 1;
  (try
     if process numbers > 10 && not (person.age < 0) then print_endline text
     else printf "%d %f %c\n" max_count ratio letter
   with
  | Bad_input message -> prerr_endline message
  | Not_found | Failure _ -> ());
  for i = 1 to max_count do
    ignore (square i)
  done;
  let rec loop n = if n > 0 then loop (n - 1) in
  loop 3;
  match tuple with
  | 1, _, _ -> ()
  | _ -> ()
