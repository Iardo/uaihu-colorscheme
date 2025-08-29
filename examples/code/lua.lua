-- comment
--[[ block
comment ]]
local json = require("json")

local MAX_COUNT <const> = 10
local Animal = {}
Animal.__index = Animal

function Animal.new(name, age)
  local self = setmetatable({}, Animal)
  self.name = name
  self.age = age or 0
  return self
end

function Animal:speak()
  return string.format("%s says hello %d", self.name, self.age)
end

local function square(value)
  return value * value
end

local numbers = { 1, 2, 3, 4, key = "value", [10] = true, nested = { a = 3.14, b = 0xFF } }
local text = 'single \'quoted\' and "double"'
local long = [[long
string]]
local ratio = 1e-3
local nothing = nil

for index, value in ipairs(numbers) do
  if value % 2 == 0 and not nothing then
    print(square(value), #numbers)
  elseif value == 3 or index > 5 then
    goto continue
  else
    break
  end
  ::continue::
end

for i = 1, MAX_COUNT, 2 do io.write(i, " ") end

local count = 0
while count < 3 do count = count + 1 end
repeat count = count - 1 until count <= 0

local ok, err = pcall(function() error("bad") end)
if not ok then print(err .. "!") end

local coroutine_example = coroutine.wrap(function() coroutine.yield(1) end)
return Animal
