--!strict
-- comment
--[[ block
comment ]]
--- Doc comment
local Players = game:GetService("Players")
local Module = require(script.Parent.Module)

local MAX_COUNT: number = 10

export type Color = "red" | "green" | "blue"
export type Person = { name: string, age: number?, tags: { string } }
type Callback<T> = (value: T, ...any) -> boolean

local Animal = {}
Animal.__index = Animal

function Animal.new(name: string, age: number?): typeof(setmetatable({} :: { name: string, age: number }, Animal))
	local self = setmetatable({}, Animal)
	self.name = name
	self.age = age or 0
	return self
end

function Animal:speak(): string
	return `{self.name} says hello {self.age + 1}`
end

local function square(value: number): number
	return value ^ 2
end

local numbers: { number } = { 1, 2, 3, 4 }
local map: { [string]: any } = { key = "value", ["other"] = 2.5, hex = 0xFF, bin = 0b1010, big = 1_000 }
local text = 'single \'quoted\' and "double"'
local long = [[long
string]]
local ratio = 1e-3
local as_cast = map.key :: string
local value = if #numbers > 3 then "many" else "few"

for index, item in ipairs(numbers) do
	if item % 2 == 0 and not map.missing then
		continue
	elseif item == 3 or index > 5 then
		break
	end
	task.spawn(function() print(square(item), #numbers) end)
end

for i = 1, MAX_COUNT, 2 do
	task.wait(0.1)
end

local ok, err = pcall(function()
	error("bad")
end)
Players.PlayerAdded:Connect(function(player: Player)
	print(`Welcome {player.Name}`)
end)
return Animal
