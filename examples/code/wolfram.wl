(* comment (* nested *) *)
BeginPackage["Example`"]

square::usage = "square[x] returns x squared."
process::usage = "process[items] processes a list."

Begin["`Private`"]

MAX$COUNT = 10;
greeting = "Hello, \"world\"\n";
ratio = 3.14*^-2;
hex = 16^^FF;
rational = 22/7;
complex = 2 + 3 I;

square[value_] := value^2
square[value_?NumericQ] /; value > 0 := value * value

factorial[0] = 1;
factorial[n_Integer?Positive] := n * factorial[n - 1]

process[items_List, opts : OptionsPattern[]] :=
 Module[{evens, total = 0, text},
  evens = Select[items, EvenQ];
  total = Total[square /@ evens];
  text = StringJoin["Total: ", ToString[total], "\n"];
  If[total > 10 && !MemberQ[items, 0],
   Print[text],
   If[Length[items] == 0 || total == 0, Return[{}], Null]
  ];
  Which[
   total < 0, "negative",
   total == 0, "zero",
   True, "positive"
  ]
 ]

classify[x_] := Switch[x, _Integer, "integer", _Real, "real", _String, "string", _, "other"]

numbers = {1, 2, 3, 4};
association = <|"key" -> "value", "other" -> 2.5, "nested" -> <|"a" -> True|>|>;
pure = (# + 1) & /@ numbers;
mapped = Map[Function[x, x^2], numbers];
pattern = RegularExpression["^[a-z]+$"];
rules = {a -> 1, b :> RandomReal[]};

Do[If[EvenQ[i], Print[i]], {i, 1, MAX$COUNT}];
While[total > 0, total -= 50];
For[i = 0, i < 3, i++, Continue[]];
Table[i^2, {i, 1, 5}] // Total // N
Plot[Sin[x], {x, 0, 2 Pi}, PlotStyle -> Red, AxesLabel -> {"x", "y"}]
Catch[Throw["bad"]]
Check[1/0, "error"]

End[]
EndPackage[]
