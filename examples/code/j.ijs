NB. comment
MAX_COUNT =: 10
name =: 'Ada'
text =: 'It''s a string'
ratio =: 3.14e_2
numbers =: 1 2 3 4 _5
matrix =: 2 3 $ i. 6
complex =: 2j3
big =: 12345x
rational =: 1r3

square =: *:
average =: +/ % #
factorial =: !
double =: 2 & *
add =: +

fibonacci =: monad define
  if. y < 2 do.
    y
  else.
    (fibonacci y - 1) + fibonacci y - 2
  end.
)

process =: verb define
  evens =. (0 = 2 | y) # y
  total =. +/ square evens
  select. #evens
    case. 0 do. 'none'
    case. 1 do. 'one'
    fcase. 2 do.
    case. do. total
  end.
)

greet =: 3 : 0
  'Hello, ' , y , '!'
)

smoutput greet name
smoutput process numbers
smoutput /:~ numbers
smoutput +/\ numbers
smoutput numbers */ numbers
smoutput |. numbers
smoutput 'abc' i. 'c'
smoutput $ matrix
for_item. numbers do.
  if. item > 2 do. smoutput item end.
end.
while. total > 0 do. total =. total - 50 end.
try. throw. catch. smoutput 'caught' end.
(+/ % #) numbers
