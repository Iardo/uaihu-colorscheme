# comment
require "json"
require "http/client"

MAX_COUNT = 10

module Example
  VERSION = "1.0.0"

  abstract class Animal
    getter name : String
    property age : Int32 = 0

    def initialize(@name : String, @age = 0)
    end

    abstract def speak : String
  end

  class Dog < Animal
    def speak : String
      "#{@name} says woof"
    end
  end

  enum Color
    Red
    Green = 5
  end

  struct Point
    property x : Float64, y : Float64

    def initialize(@x, @y)
    end
  end
end

macro define_method(name, value)
  def {{name.id}}
    {{value}}
  end
end

def square(value : Int32) : Int32
  value * value
end

dog = Example::Dog.new("Rex", age: 3)
numbers = [1, 2, 3].map { |n| square(n) }
table = {"key" => 1, :symbol => 2.5}
pattern = /^[a-z]+$/i
text = "Value: #{dog.speak} \n"
char = 'a'

if dog.age > 2 && !numbers.empty?
  puts text
elsif dog.age == 0
  puts :unknown
else
  nil
end

begin
  raise ArgumentError.new("bad")
rescue ex : ArgumentError
  puts ex.message
ensure
  puts "done"
end

spawn do
  puts "fiber"
end
