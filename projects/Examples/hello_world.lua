--[[
    Hello World Example
    A simple Lua script demonstrating basic output
]]

-- Print a message to the console
print("Hello, World from Lua!")

-- Print multiple values with a single print statement
print("The answer is:", 42)

-- Using string concatenation with the .. operator
local name = "LIDE User"
print("Welcome, " .. name .. "!")

-- Using string interpolation (Lua 5.3+)
print(string.format("Current Lua version: %s", _VERSION))

-- Wait for user input before exiting (useful for testing)
print("\nWhat is your name?")
s = io.read("*l")
if not s then
    s = "friend"
end
print("Welcome, " .. s .. "!")
