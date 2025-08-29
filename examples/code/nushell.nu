#!/usr/bin/env nu
# comment
use std assert
use std/log
source ./helpers.nu

const MAX_COUNT = 10
let name = "World"
let ratio = 3.14e-2
let hex = 0xFF
let size = 5mb
let span = 2hr + 30min
let date = 2024-01-15T10:00:00+00:00
let nothing = null
let range = 1..10

mut counter = 0

def square [value: int] -> int {
    $value * $value
}

def "my greet" [
    who?: string = "World"    # optional with default
    --loud (-l)               # flag
    --times: int = 1
    ...rest: string
] {
    let text = $"Hello, ($who)! ($rest | str join ', ') (1 + 2)"
    if $loud { $text | str upcase } else { $text }
}

alias ll = ls -l
$env.PATH = ($env.PATH | split row (char esep) | prepend "/opt/bin")
$env.config.show_banner = false

let record = {name: "Ada", age: 36, tags: [a b c], nested: {key: "value"}}
let table = [[name age]; [Ada 36] [Linus 54]]
let evens = [1 2 3 4] | where {|n| $n mod 2 == 0} | each {|n| square $n}

ls **/*.rs
    | where size > 1kb and name !~ "test"
    | sort-by modified --reverse
    | select name size
    | first 5

for item in [1 2 3] {
    if $item > 2 and not ($name | is-empty) {
        continue
    } else if $item == 3 or ($record.age | is-empty) {
        break
    } else {
        print $item
    }
}

while $counter < $MAX_COUNT { $counter += 1 }

match $counter {
    0 => { print "zero" }
    1..5 => { print "small" }
    _ => { print $"($counter) ($record.name)" }
}

try { error make {msg: "bad"} } catch {|err| print $err.msg }
open data.json | get users.0.name | str trim | to json
http get https://example.com | lines | parse "{key}={value}"
