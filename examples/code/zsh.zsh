#!/usr/bin/env zsh
# comment
setopt extended_glob pipe_fail
autoload -Uz compinit && compinit

typeset -r MAX_COUNT=10
typeset -a items=(a b c)
typeset -A map=(key value other 2.5)
name="World"

greet() {
  local target="${1:-$name}"
  print -P "%F{green}Hello, ${target}!%f ${#items} ${items[1]} ${(U)target} $(date +%Y)"
}

function process {
  local -i total=0
  for item in ${(k)map}; do
    (( total += ${#item} * 2 ))
  done
  print $total
}

if [[ -f ~/.zshrc && $name == W* ]]; then
  greet $name
elif (( MAX_COUNT > 5 )) || ! command -v git &>/dev/null; then
  print 'single quoted $not_expanded'
else
  return 1
fi

for i in {1..3}; do
  print $i | grep -E '^[0-9]+$' >> output.log 2>&1
done

for file in **/*.txt(.N); do
  print ${file:t:r} ${file:h}
done

while read -r line; do
  case $line in
    start) print starting ;;
    stop|halt) print stopping ;;
    *) print unknown ;;
  esac
done < <(print -l start stop)

result=$(( MAX_COUNT * 2 + 1 ))
alias ll='ls -la'
bindkey '^R' history-incremental-search-backward
export PATH="$HOME/bin:$PATH"
trap 'print bye' EXIT
