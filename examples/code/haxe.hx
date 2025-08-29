// comment
/* block comment */
package example;

import haxe.ds.StringMap;
import js.Browser;

using StringTools;

enum Color {
  Red;
  Green;
  Custom(r:Int, g:Int, b:Int);
}

typedef Point = {
  var x:Float;
  var y:Float;
}

interface Speaker {
  public function speak():String;
}

@:keep
abstract class Animal implements Speaker {
  static inline final MAX_COUNT = 10;
  var name:String;
  public var age(default, null):Int;

  public function new(name:String, age:Int = 0) {
    this.name = name;
    this.age = age;
  }

  public function speak():String {
    return '$name says hello ${age + 1}';
  }
}

class Main {
  static function square(value:Int):Int {
    return value * value;
  }

  static function main() {
    var map = new StringMap<Int>();
    var numbers = [1, 2, 3, 4];
    var squares = [for (n in numbers) if (n % 2 == 0) square(n)];
    var pattern = ~/^[a-z]+$/i;
    var text = "double \"quoted\"";
    var ratio = 3.14;

    map.set("key", 1);
    switch (Custom(1, 2, 3)) {
      case Red: trace("red");
      case Custom(r, _, _) if (r > 0): trace(r);
      default: trace("other");
    }

    try {
      for (item in numbers) if (item > 2) break;
      throw "error";
    } catch (e:String) {
      trace(e);
    }
    #if js
    Browser.console.log(text);
    #end
  }
}
