// comment
/* block comment */
#import "@preview/cetz:0.2.2": canvas, draw
#set document(title: "Example", author: "Author Name")
#set page(paper: "a4", margin: (x: 2cm, y: 2.5cm), numbering: "1")
#set text(font: "Linux Libertine", size: 11pt, lang: "en")
#set heading(numbering: "1.1")
#show heading: it => block(text(weight: "bold", it.body))
#show "Typst": name => box(text(fill: rgb("#3498db"), name))

#let MAX_COUNT = 10
#let square(value) = value * value
#let card(title, body: none, ..rest) = {
  let width = 50% - 1em
  block(stroke: 1pt + gray, inset: 8pt, radius: 4pt)[
    *#title* \
    #body
  ]
}

= Introduction <sec:intro>

Some *bold*, _italic_ and `raw` text, a link to https://example.com and a reference to @sec:intro.
Escaped \# and a label #label("custom").

== Math

Inline math $E = m c^2$ and display math:

$ integral_0^infinity e^(-x^2) dif x = sqrt(pi) / 2, quad vec(a, b) in RR^n $

== Code

#let numbers = (1, 2, 3, 4)
#let evens = numbers.filter(n => calc.rem(n, 2) == 0)
#let person = (name: "Ada", age: 36, active: true, nothing: none)

#for (index, item) in numbers.enumerate() {
  if item > 2 and person.active {
    [Item #index: #square(item) \ ]
  } else if item == 3 or person.nothing == none {
    continue
  } else {
    break
  }
}

#card("Title", body: [Content with #text(red)[color] and #(3.14 + 0xFF * 2em)])

- bullet item
+ numbered item
/ Term: Definition

#figure(
  image("image.png", width: 80%),
  caption: [A figure],
) <fig:image>

```python
def hello():
    print("hello")
```
