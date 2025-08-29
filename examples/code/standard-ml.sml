(* comment (* nested *) *)
structure Example =
struct
  open List

  val max_count = 10

  datatype color = Red | Green | Custom of int * int * int

  type person = { name : string, age : int }

  datatype 'a tree = Leaf | Node of 'a tree * 'a * 'a tree

  exception BadInput of string

  fun square (value : int) : int = value * value

  fun factorial 0 = 1
    | factorial n = n * factorial (n - 1)

  fun process items =
    let
      val evens = List.filter (fn n => n mod 2 = 0) items
      val squares = List.map square evens
    in
      foldl (op +) 0 squares
    end

  fun classify n =
    if n < 0 then "negative"
    else if n = 0 then "zero"
    else "positive"

  fun insert (Leaf, x) = Node (Leaf, x, Leaf)
    | insert (Node (l, v, r), x) =
        if x < v then Node (insert (l, x), v, r)
        else Node (l, v, insert (r, x))

  val person = { name = "Ada", age = 36 }
  val numbers = [1, 2, 3, 4]
  val ratio = 3.14e~2
  val letter = #"a"
  val text = "double \"quoted\"\n"
  val hex = 0wxFF
  val tuple = (1, "two", 3.0)
  val negative = ~5

  val _ =
    (print (text ^ Int.toString (process numbers) ^ "\n");
     case #name person of
       "Ada" => print "hi\n"
     | _ => raise BadInput "unknown")
    handle BadInput message => print (message ^ "\n")
         | Div => ()
end

signature SPEAKER =
sig
  type t
  val speak : t -> string
end

functor MakeSpeaker (S : SPEAKER) =
struct
  fun twice x = S.speak x ^ S.speak x
end
