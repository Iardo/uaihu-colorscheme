⍝ comment
⎕IO←1 ⋄ ⎕ML←1
MAX_COUNT←10
name←'Ada'
text←'It''s a string'
ratio←3.14E¯2
hex←16⊥15 15
numbers←1 2 3 4 ¯5
matrix←2 3⍴⍳6

square←{⍵×⍵}
average←{(+/⍵)÷≢⍵}
factorial←{⍵≤1:1 ⋄ ⍵×∇ ⍵-1}

∇ result←process items;evens;total
  evens←(0=2|items)/items
  total←+/square¨evens
  :If total>10
    result←total,evens
  :ElseIf 0=≢items
    result←⍬
  :Else
    result←'small'
  :EndIf
∇

∇ Greet who
  ⎕←'Hello, ',who,'!'
∇

:Namespace Example
  :Class Animal
    :Field Public name←''
    ∇ make name
      :Access Public
      :Implements Constructor
      ⎕THIS.name←name
    ∇
  :EndClass
:EndNamespace

⍝ idioms
(+/÷≢)numbers
⌽numbers
⍋numbers
numbers[⍋numbers]
+\numbers
numbers∘.×numbers
{⍺+⍵}/numbers
'abc'⍳'c'
⍴matrix
matrix[1;]
:For i :In ⍳MAX_COUNT
  :If 0=2|i ⋄ ⎕←i ⋄ :EndIf
:EndFor
:While total>0
  total-←50
:EndWhile
:Trap 0
  ⎕SIGNAL 11
:Else
  ⎕←⎕DMX.EM
:EndTrap
{⍵}⍣3⊢1
