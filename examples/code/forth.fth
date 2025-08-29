\ comment
( inline comment )
10 constant MAX-COUNT
variable counter
create buffer 64 allot

: square ( n -- n*n )
  dup * ;

: greet ( -- )
  ." Hello, World!" cr ;

: process ( n -- )
  dup 0> if
    square . 
  else
    drop ." negative" cr
  then ;

: loop-example ( -- )
  MAX-COUNT 0 do
    i 2 mod 0= if i . then
  loop cr ;

: countdown ( n -- )
  begin
    dup . 1-
    dup 0=
  until drop ;

: string-example
  s" Hello" type
  [char] A emit
  $FF . 3 4 + . ;

0 counter !
counter @ 1+ counter !
5 process
greet
