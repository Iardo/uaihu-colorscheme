# comment
'Hello, world!'puts
10,{.*}%          # squares of 0..9
1 2+3*            # arithmetic
[1 2 3 4]{2%!}, # filter evens
"abc"{1+}%        # increment each character
{.2%{3*)}{2/}if}:collatz;
100,{1+:n[3 5]{n\%!}%"Fizz""Buzz"2/?{1}or}%
5,{1+}%{+}*      # sum
"ab"2*           # repeat
~                 # eval
{`}:str;
