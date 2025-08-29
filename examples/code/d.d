// comment
/* block comment */
/+ nested /+ comment +/ +/
module example;

import std.stdio;
import std.algorithm : map, filter;
import std.range;

enum MAX_COUNT = 10;
enum Color { red, green, blue }

interface Speaker {
    string speak();
}

class Animal : Speaker {
    private string name;
    protected int age;

    this(string name, int age = 0) {
        this.name = name;
        this.age = age;
    }

    override string speak() const {
        return name ~ " says hello";
    }
}

struct Point(T) {
    T x, y;
}

T square(T)(T value) pure nothrow @safe {
    return value * value;
}

void main() {
    auto animal = new Animal("Rex", 3);
    immutable double ratio = 3.14;
    string text = `raw "string"`;
    char letter = 'a';
    int[] numbers = [1, 2, 3, 4];
    auto evens = numbers.filter!(n => n % 2 == 0).map!(n => square(n));

    foreach (index, value; evens) {
        writefln("%d: %s", index, value);
    }

    try {
        if (animal is null || numbers.length > MAX_COUNT) throw new Exception("bad");
    } catch (Exception e) {
        writeln(e.msg);
    } finally {
        writeln(animal.speak());
    }
}
