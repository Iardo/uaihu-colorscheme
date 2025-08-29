# comment
def double(f): f * 2;

.users
| map(select(.age >= 18 and .active != false))
| group_by(.role)
| map({
    role: .[0].role,
    total: length,
    names: [.[] | .name | ascii_downcase],
    average: (map(.age) | add / length),
    note: "plain \(.[0].role) text"
  })
| sort_by(.total) | reverse
| .[] as $group
| if $group.total > 1 then $group else empty end
| try .names[0] catch null
| reduce .[] as $item (0; . + $item)
| ..|numbers|double(.)
