#!/usr/bin/env fish
# comment
set -l MAX_COUNT 10
set -g name World
set -gx PATH $HOME/bin $PATH
set -x EDITOR nvim
set -e unused_variable
set items a b c

function greet --description "Greets someone" --argument-names who
    set -l target (string trim -- $who)
    echo "Hello, $target! Items: $(count $items) $items[1] $HOME"
    printf '%s\n' 'single quoted $not_expanded'
end

function process
    set -l total 0
    for item in $argv
        set total (math "$total + $item * 2")
    end
    echo $total
    return 0
end

abbr -a gs 'git status'
alias ll 'ls -la'

if test -f ~/.config/fish/config.fish -a "$name" = World
    greet $name
else if test $MAX_COUNT -gt 5; or not command -sq git
    echo 'unknown'
else
    exit 1
end

for i in (seq 1 3)
    echo $i | grep -E '^[0-9]+$' >> output.log 2>&1
end

while read -l line
    switch $line
        case start
            echo starting
        case 'stop*' halt
            echo stopping
        case '*'
            echo unknown
    end
end < input.txt

set result (math $MAX_COUNT \* 2 + 1)
begin
    echo grouped
end | string upper

and echo success
or echo failure
status is-interactive; and bind \cr history-pager
function on_exit --on-event fish_exit; echo bye; end
