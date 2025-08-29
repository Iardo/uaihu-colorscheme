# comment
###
block comment
###
MAX_COUNT = 10

class Animal
  constructor: (@name, age = 0) ->
    @age = age

  speak: (words...) ->
    "#{@name} says #{words.join ' '}"

  @create: (name) -> new Animal name

class Dog extends Animal
  speak: -> super 'woof'

square = (value) -> value * value
double = (value) => value * 2

numbers = [1, 2, 3, 4]
squares = (square n for n in numbers when n % 2 is 0)
config =
  name: 'Ada'
  tags: ['a', 'b']
  enabled: yes
  ratio: 3.14
  pattern: /^[a-z]+$/gi
  text: """
    multi-line
    #{MAX_COUNT} string
  """

if config.enabled and not config.missing?
  console.log config.name ? 'unknown'
else if numbers.length > 5
  console.log 'many'
else
  console.log 'few'

try
  switch config.name
    when 'Ada' then console.log 'hi'
    else throw new Error 'unknown'
catch err
  console.error err.message
finally
  console.log 'done'
