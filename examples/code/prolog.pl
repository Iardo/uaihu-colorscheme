% comment
/* block comment */
:- use_module(library(lists)).
:- dynamic counter/1.

max_count(10).

parent(tom, bob).
parent(bob, ann).
parent(bob, pat).

grandparent(Grand, Child) :-
    parent(Grand, Parent),
    parent(Parent, Child).

ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :-
    parent(X, Z),
    ancestor(Z, Y).

square(Value, Result) :-
    Result is Value * Value.

factorial(0, 1) :- !.
factorial(N, Result) :-
    N > 0,
    N1 is N - 1,
    factorial(N1, R1),
    Result is N * R1.

sum_list([], 0).
sum_list([Head|Tail], Sum) :-
    sum_list(Tail, TailSum),
    Sum is Head + TailSum.

classify(N, Kind) :-
    (   N < 0 -> Kind = negative
    ;   N =:= 0 -> Kind = zero
    ;   Kind = positive
    ).

process(Items, Squares) :-
    include([N]>>(0 is N mod 2), Items, Evens),
    maplist(square, Evens, Squares).

greet(Name) :-
    format("Hello, ~w! ~a ~d~n", [Name, 'quoted atom', 29]),
    atom_codes(Name, _Codes),
    \+ Name = "nobody",
    Char = 0'a, Ratio = 3.14e-2,
    write(Char-Ratio), nl.

:- initialization(main).
main :- findall(X, parent(bob, X), Children), print(Children), halt.
