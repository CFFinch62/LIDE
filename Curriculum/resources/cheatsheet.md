# Lua Syntax Reference - LIDE Curriculum

## Overview
This cheatsheet provides a quick reference for Lua syntax used in the LIDE curriculum. Lua is a lightweight, high-level scripting language known for its simplicity and flexibility.

## Basic Structure

### Program Structure
```lua
-- Program Name
-- Description of what the program does

-- Variable declarations
-- Main program logic
```

### Comments
```lua
-- Single line comment
--[[
  Multi-line comment
  block
--]]
```

## Variables and Data Types

### Variable Declaration
```lua
local variableName = value
```

### Common Data Types
- `number` - Numbers (both integer and float)
- `string` - Text
- `boolean` - True/False
- `table` - Arrays, dictionaries, objects
- `function` - Functions
- `nil` - Null/undefined value

### Variable Assignment
```lua
local number = 42
local price = 19.99
local name = "John"
local flag = true
local myTable = {}
```

## Input and Output

### Input
```lua
local input = io.read()           -- Read a line
local number = io.read("*n")      -- Read a number
local word = io.read("*l")        -- Read a line (string)
```

### Output
```lua
print("Hello, World!")
print("The result is:", result)
io.write("No newline: ", value)
```

### Formatted Output
```lua
print(string.format("Price: %.2f", price))
print(string.format("Name: %s, Age: %d", name, age))
```

## Control Structures

### If Statements
```lua
if condition then
    -- statements
end
```

### If-Else Statements
```lua
if condition then
    -- statements
else
    -- statements
end
```

### If-Else If-Else
```lua
if condition1 then
    -- statements
elseif condition2 then
    -- statements
else
    -- statements
end
```

## Loops

### For Loops
```lua
-- Numeric for loop
for i = 1, 10 do
    -- statements
end

-- Numeric for loop with step
for i = 1, 10, 2 do
    -- statements
end

-- Generic for loop (iterate over table)
for key, value in pairs(table) do
    -- statements
end

-- Generic for loop (iterate over array)
for index, value in ipairs(array) do
    -- statements
end
```

### While Loops
```lua
while condition do
    -- statements
end
```

### Repeat-Until Loops
```lua
repeat
    -- statements
until condition
```

## Tables (Arrays and Dictionaries)

### Table Creation
```lua
local array = {1, 2, 3, 4, 5}           -- Array
local dict = {name = "John", age = 25}   -- Dictionary
local mixed = {1, 2, name = "John"}      -- Mixed
```

### Table Access
```lua
local value = array[1]                   -- Array access (1-indexed)
local name = dict.name                   -- Dictionary access
local name = dict["name"]                -- Alternative syntax
```

### Table Operations
```lua
table.insert(array, value)               -- Insert at end
table.insert(array, position, value)     -- Insert at position
table.remove(array, position)            -- Remove element
local length = #array                     -- Get length
```

## Functions

### Function Definition
```lua
function functionName(parameter1, parameter2)
    -- statements
    return value
end

-- Alternative syntax
local functionName = function(parameter1, parameter2)
    -- statements
    return value
end
```

### Function Call
```lua
local result = functionName(arg1, arg2)
functionName(arg1, arg2)  -- No return value needed
```

### Multiple Return Values
```lua
function getCoordinates()
    return x, y
end

local x, y = getCoordinates()
```

## String Operations

### String Length
```lua
local length = #stringVariable
local length = string.len(stringVariable)
```

### String Concatenation
```lua
local fullName = firstName .. " " .. lastName
```

### String Functions
```lua
local upper = string.upper(string)
local lower = string.lower(string)
local sub = string.sub(string, start, end)
local find = string.find(string, pattern)
local gsub = string.gsub(string, pattern, replacement)
```

### String Comparison
```lua
if string1 == string2 then
    -- strings are equal
end

if string1 < string2 then
    -- string1 comes before string2
end
```

## Mathematical Operations

### Basic Operators
- `+` Addition
- `-` Subtraction
- `*` Multiplication
- `/` Division
- `%` Modulo (remainder)
- `^` Exponentiation
- `-` Unary minus

### Mathematical Functions
```lua
local abs = math.abs(number)           -- Absolute value
local floor = math.floor(number)       -- Floor
local ceil = math.ceil(number)         -- Ceiling
local sqrt = math.sqrt(number)         -- Square root
local random = math.random()           -- Random number (0-1)
local random = math.random(min, max)   -- Random number in range
local max = math.max(a, b, c)          -- Maximum
local min = math.min(a, b, c)          -- Minimum
```

### Trigonometric Functions
```lua
local sin = math.sin(angle)            -- Sine
local cos = math.cos(angle)            -- Cosine
local tan = math.tan(angle)            -- Tangent
local asin = math.asin(number)         -- Arcsine
local acos = math.acos(number)         -- Arccosine
local atan = math.atan(number)         -- Arctangent
```

## Logical Operators

### Comparison Operators
- `==` Equal to
- `~=` Not equal to
- `<` Less than
- `>` Greater than
- `<=` Less than or equal to
- `>=` Greater than or equal to

### Logical Operators
- `and` Logical AND
- `or` Logical OR
- `not` Logical NOT

### Truth Values
- `false` and `nil` are false
- Everything else is true (including 0 and "")

## File Operations

### File Reading
```lua
local file = io.open("filename.txt", "r")
if file then
    local content = file:read("*all")
    file:close()
end
```

### File Writing
```lua
local file = io.open("filename.txt", "w")
if file then
    file:write("Hello, World!")
    file:close()
end
```

### File Appending
```lua
local file = io.open("filename.txt", "a")
if file then
    file:write("New line")
    file:close()
end
```

## Error Handling

### Pcall (Protected Call)
```lua
local success, result = pcall(functionName, arg1, arg2)
if success then
    -- Function succeeded
    print("Result:", result)
else
    -- Function failed
    print("Error:", result)
end
```

### Error Function
```lua
error("This is an error message")
```

## Common Patterns

### Input Validation
```lua
repeat
    io.write("Enter a positive number: ")
    local input = io.read("*n")
until input and input > 0
```

### Table Traversal
```lua
-- Array traversal
for i = 1, #array do
    print(array[i])
end

-- Dictionary traversal
for key, value in pairs(dict) do
    print(key, value)
end
```

### Finding Maximum/Minimum
```lua
local maxValue = array[1]
for i = 2, #array do
    if array[i] > maxValue then
        maxValue = array[i]
    end
end
```

### Menu System
```lua
repeat
    print("1. Option One")
    print("2. Option Two")
    print("3. Exit")
    io.write("Enter choice: ")
    local choice = io.read("*n")
    
    if choice == 1 then
        -- Handle option 1
    elseif choice == 2 then
        -- Handle option 2
    elseif choice == 3 then
        break
    else
        print("Invalid choice")
    end
until false
```

## Functional Programming Features

### Anonymous Functions
```lua
local square = function(x) return x * x end
local result = square(5)
```

### Higher-Order Functions
```lua
function map(array, func)
    local result = {}
    for i = 1, #array do
        result[i] = func(array[i])
    end
    return result
end

local numbers = {1, 2, 3, 4, 5}
local squares = map(numbers, function(x) return x * x end)
```

### Closures
```lua
function createCounter()
    local count = 0
    return function()
        count = count + 1
        return count
    end
end

local counter = createCounter()
print(counter())  -- 1
print(counter())  -- 2
```

## Best Practices

1. **Use `local` for variables** to avoid global scope pollution
2. **Add comments** to explain complex logic
3. **Validate all user inputs**
4. **Use appropriate data types**
5. **Handle errors gracefully**
6. **Keep functions focused and small**
7. **Use consistent indentation**
8. **Test with different inputs**

## Common Mistakes to Avoid

1. **Forgetting `end` statements** (if, for, while, function)
2. **Array index out of bounds** (Lua arrays are 1-indexed)
3. **Infinite loops**
4. **Not initializing variables**
5. **String vs number comparisons**
6. **Missing parentheses in expressions**
7. **Not closing files**

## Conversion from BASIC

### BASIC to Lua
```basic
FOR i = 1 TO 10
    PRINT i
NEXT i
```

Becomes:
```lua
for i = 1, 10 do
    print(i)
end
```

### Variable Declaration
```basic
DIM numbers(10) AS INTEGER
```

Becomes:
```lua
local numbers = {}
```

### Function Definition
```basic
FUNCTION add(a, b) AS INTEGER
    add = a + b
END FUNCTION
```

Becomes:
```lua
function add(a, b)
    return a + b
end
```

---

© 2025 Chuck Finch - Fragillidae Software 