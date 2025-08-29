#!/usr/bin/env tclsh
# comment
package require Tcl 8.6

set MAX_COUNT 10
set name "Ada"
set ratio 3.14
set list {a b c {nested list}}
array set map {key value other 2.5}
dict set config host "localhost"

namespace eval example {
    variable counter 0
    namespace export square
}

proc square {value} {
    return [expr {$value * $value}]
}

proc greet {{who "World"} args} {
    puts "Hello, $who! ${name} \$escaped [string toupper $who]"
}

oo::class create Animal {
    variable name age
    constructor {n {a 0}} {
        set name $n
        set age $a
    }
    method speak {} {
        return "$name says hello"
    }
}

set animal [Animal new "Rex" 3]

foreach item $list {
    if {$item eq "a" && [string length $item] > 0} {
        continue
    } elseif {$item ne "b" || $MAX_COUNT >= 10} {
        puts [$animal speak]
    } else {
        break
    }
}

for {set i 0} {$i < $MAX_COUNT} {incr i 2} {
    puts -nonewline "$i "
}

set count 0
while {$count < 3} { incr count }

switch -glob -- $name {
    A* { puts "starts with A" }
    default { puts "other" }
}

if {[catch {error "bad"} message options]} {
    puts stderr $message
}

set result [lmap n {1 2 3 4} {expr {$n * 2}}]
regsub -all {[aeiou]} $name {*} masked
puts [format "%d %s %.2f" 0xFF $masked $ratio]
