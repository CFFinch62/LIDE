--[[
    Functions Example
    Demonstrates various ways to define and use functions in Lua
]]

-- Basic function definition
function greet(name)
    return "Hello, " .. name .. "!"
end

-- Call the function
print(greet("World"))

-- Functions are first-class values and can be assigned to variables
local sayHello = greet
print(sayHello("Lua Programmer"))

-- Anonymous functions
local add = function(a, b)
    return a + b
end

print("5 + 3 =", add(5, 3))

-- Functions with multiple return values
function divide(a, b)
    if b == 0 then
        return nil, "Error: Division by zero"
    end
    return a / b, "Operation successful"
end

-- Capture multiple return values
local result, message = divide(10, 2)
print(result, message)

-- Using multiple returns with error handling
result, message = divide(10, 0)
if not result then
    print(message)
else
    print("Result:", result)
end

-- Variable arguments using ...
function sum(...)
    local total = 0
    for _, value in ipairs({...}) do
        total = total + value
    end
    return total
end

print("Sum of 1,2,3,4,5:", sum(1, 2, 3, 4, 5))

-- Closures - functions that remember their environment
function counter()
    local count = 0
    return function()
        count = count + 1
        return count
    end
end

local c1 = counter()
local c2 = counter()

print(c1())  -- 1
print(c1())  -- 2
print(c2())  -- 1 (separate counter)
print(c1())  -- 3

-- Recursion
function factorial(n)
    if n <= 1 then
        return 1
    else
        return n * factorial(n - 1)
    end
end

print("Factorial of 5:", factorial(5))  -- 120

print("\nPress Enter to exit...")
io.read()
