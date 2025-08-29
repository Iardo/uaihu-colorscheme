-- comment
/- block comment -/
/-- Doc comment -/
import Std.Data.HashMap
open Nat List

namespace Example

def MAX_COUNT : Nat := 10

inductive Color where
  | red
  | green
  | custom (r g b : Nat)
  deriving Repr, BEq

structure Person where
  name : String
  age  : Nat := 0
  tags : List String := []
  deriving Repr

class Speaker (α : Type) where
  speak : α → String

instance : Speaker Person where
  speak p := s!"{p.name} says hello {p.age + 1}"

def square (value : Nat) : Nat := value * value

def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n

theorem square_zero : square 0 = 0 := by
  simp [square]

theorem add_comm_example (a b : Nat) : a + b = b + a := by
  induction a with
  | zero => simp
  | succ n ih =>
    rw [Nat.succ_add, ih]
    omega

lemma square_pos (n : Nat) (h : n > 0) : square n > 0 := by
  unfold square
  exact Nat.mul_pos h h

def process (items : List Nat) : Nat :=
  let evens := items.filter (fun n => n % 2 == 0)
  let squares := evens.map square
  squares.foldl (· + ·) 0

def main : IO Unit := do
  let numbers := [1, 2, 3, 4]
  let text := "double \"quoted\"\n"
  let letter := 'a'
  let ratio := 3.14e-2
  let hex := 0xFF
  let mut counter := 0
  for item in numbers do
    if item > 2 && counter != 0 then continue
    counter := counter + square item
  match process numbers with
  | 0 => IO.println "zero"
  | n => IO.println s!"{text}{letter}{ratio}{hex}{n}"

#eval process [1, 2, 3, 4]
#check @square_pos

end Example
