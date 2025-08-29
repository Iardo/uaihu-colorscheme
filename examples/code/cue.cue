// comment
package example

import (
	"strings"
	"list"
)

#Person: {
	name!:   string
	age?:    int & >=0 & <=150
	email:   =~"^[a-z]+@[a-z]+\\.com$"
	role:    "admin" | "editor" | *"viewer"
	tags:    [...string]
	active:  bool | *true
	nothing: null
}

MAX_COUNT: 10
ratio:     3.14e-2
hex:       0xFF
text:      "Hello, \(name)! \"quoted\""
raw:       #"raw "string" \n"#
multi: """
	multi-line
	string
	"""

person: #Person & {
	name: "Ada"
	age:  36
	email: "ada@example.com"
	tags: ["a", "b"]
}

squares: [for n in list.Range(0, MAX_COUNT, 1) if n > 2 {n * n}]
upper:   strings.ToUpper(person.name)

if person.age > 18 {
	adult: true
}

_hidden: "value"
let local = person.name
@tag(build)
