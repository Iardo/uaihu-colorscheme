# comment
#= block
comment =#
module Example

using LinearAlgebra
import Base: show

export Animal, square

const MAX_COUNT = 10

abstract type Creature end

struct Animal <: Creature
    name::String
    age::Int
end

mutable struct Counter{T<:Number}
    value::T
end

"""
Docstring for `square`.
"""
function square(value::Number)::Number
    return value * value
end

cube(value) = value^3

macro twice(expression)
    return quote
        $(esc(expression))
        $(esc(expression))
    end
end

function process(items::Vector{Int})
    evens = [square(n) for n in items if n % 2 == 0]
    total = sum(x -> x + 1, evens)
    text = "Total: $total and $(length(evens)) items\n"
    pattern = r"^[a-z]+$"i
    symbol = :name
    letter = 'a'
    matrix = [1 2; 3 4]
    ratio = 3.14e-2im
    range = 1:2:MAX_COUNT
    broadcasted = square.(items) .+ 1

    for (index, item) in enumerate(items)
        if item > 2 && !isempty(evens)
            continue
        elseif item == 0 || index > 5
            break
        else
            @show item
        end
    end

    while total > 0
        total -= 50
    end

    try
        throw(ArgumentError("bad"))
    catch err
        println(err)
    finally
        println(text)
    end
    return total, matrix, symbol, letter, pattern, ratio, range, broadcasted
end

end
