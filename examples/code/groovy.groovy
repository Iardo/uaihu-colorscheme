// comment
/* block comment */
#!/usr/bin/env groovy
package example

import groovy.json.JsonSlurper
import java.util.concurrent.*

@groovy.transform.ToString
class Person {
    static final int MAX_COUNT = 10
    String name
    int age = 0

    def greet(String other = "World") {
        return "Hello, ${other}! I am $name"
    }
}

trait Walker {
    void walk() { println "walking" }
}

def square = { int value -> value * value }

def process(List<Integer> items) {
    items.findAll { it % 2 == 0 }
         .collect { square(it) }
         .inject(0) { acc, value -> acc + value }
}

def person = new Person(name: "Ada", age: 36)
def numbers = [1, 2, 3, 4]
def map = [key: 'value', "other": 2.5]
def pattern = ~/^[a-z]+$/
def text = '''multi-line
string'''
def slashy = /raw\path/
def ratio = 3.14G
def range = 1..10

if (person?.age > 18 && !numbers.isEmpty()) {
    println person.greet()
} else if (map.key == 'value') {
    println "match"
} else {
    println null
}

try {
    numbers.each { println it }
    assert numbers.size() == 4 : "wrong size"
} catch (IOException | RuntimeException e) {
    println e.message
} finally {
    println "done"
}

for (item in numbers) { if (item > 2) break }
switch (person.name) { case "Ada": println "hi"; break; default: println "unknown" }
