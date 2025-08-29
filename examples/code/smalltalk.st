"comment"
Object subclass: #Animal
    instanceVariableNames: 'name age'
    classVariableNames: 'Count'
    package: 'Example'.

Animal class >> named: aName
    "Creates a new animal."
    ^ self new setName: aName; yourself

Animal >> setName: aName
    name := aName.
    age := 0.

Animal >> speak
    ^ name , ' says hello ' , age printString

Animal >> classify: aNumber
    aNumber < 0 ifTrue: [ ^ #negative ].
    aNumber = 0 ifTrue: [ ^ #zero ].
    ^ #positive

| animal numbers evens total text letter ratio |
animal := Animal named: 'Rex'.
numbers := #(1 2 3 4).
text := 'It''s a string'.
letter := $a.
ratio := 3.14e-2.
total := 0.
evens := numbers select: [ :each | each even ].

numbers do: [ :item |
    (item > 2 and: [ animal notNil ])
        ifTrue: [ total := total + item ]
        ifFalse: [ Transcript show: item printString; cr ] ].

1 to: 10 by: 2 do: [ :i | total := total + (i * i) ].
[ total > 0 ] whileTrue: [ total := total - 50 ].
5 timesRepeat: [ total := total + 1 ].

[ self error: 'bad' ]
    on: Error
    do: [ :error | Transcript show: error messageText; cr ]
    ensure: [ Transcript show: 'done' ].

{ 1. 2. 3 } collect: [ :n | n squared ].
thisContext. super. self. true. false. nil.
Transcript show: animal speak; show: 16rFF printString; cr.
