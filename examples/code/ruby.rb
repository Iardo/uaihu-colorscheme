# comment
=begin
block comment
=end
require "json"
require_relative "helpers"

MAX_COUNT = 10

module Speaker
  def speak
    raise NotImplementedError
  end
end

class Animal
  include Speaker
  extend Comparable
  attr_accessor :name, :age
  @@count = 0
  @registry = {}

  def initialize(name, age = 0, *rest, key: nil, **options, &block)
    @name = name
    @age = age
    @@count += 1
  end

  def speak
    "#{@name} says hello #{@age} #{self.class}"
  end

  def self.create(*args)
    new(*args)
  end

  private

  def secret = 42
end

class Dog < Animal
  def speak = super.upcase
end

square = ->(value) { value ** 2 }
numbers = [1, 2, 3, 4]
hash = { key: "value", "other" => 2.5, :symbol => :value }
evens = numbers.select(&:even?).map { |n| square.call(n) }
pattern = /^[a-z]+$/i
text = 'single #{not_interpolated}'
heredoc = <<~TEXT
  Hello, #{hash[:key]}
TEXT
words = %w[a b c]
symbols = %i[x y z]

numbers.each_with_index do |item, index|
  next if item < 2
  if item > 2 && !text.nil?
    puts item
  elsif item == 3 or index.zero?
    break
  else
    redo unless true
  end
end

begin
  raise ArgumentError, "bad"
rescue ArgumentError, TypeError => error
  puts error.message
else
  puts "ok"
ensure
  puts "done"
end

case numbers.size
when 0 then puts "none"
when 1..5 then puts "some"
else puts 0xFF, 3.14, 1_000
end

puts defined?(foo), __FILE__, $stdout.class, $PROGRAM_NAME
