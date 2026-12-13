# BASIC to Lua Translation Guide

## Overview
This guide helps students translate programs from BASIC (learned in BIDE) to Lua programming syntax (used in LIDE). Understanding this translation process is crucial for applying programming concepts in a modern scripting language.

## Basic Translation Patterns

### Program Structure

**BASIC:**
```basic
REM Program Name
REM Description of what the program does

' Variable declarations
' Main program logic

END
```

**Lua:**
```lua
-- Program Name
-- Description of what the program does

-- Variable declarations
-- Main program logic
```

### Comments

**BASIC:**
```basic
REM Single line comment
' Also a single line comment
```

**Lua:**
```lua
-- Single line comment
--[[
  Multi-line comment
  block
--]]
```

## Variable Declarations

### Simple Variables

**BASIC:**
```basic
DIM number AS INTEGER
DIM name AS STRING
DIM price AS SINGLE
```

**Lua:**
```lua
local number = 0
local name = ""
local price = 0.0
```

### Arrays

**BASIC:**
```basic
DIM numbers(10) AS INTEGER
```

**Lua:**
```lua
local numbers = {}
```

## Assignment Statements

**BASIC:**
```basic
number = 42
name = "John"
result = value1 + value2
```

**Lua:**
```lua
local number = 42
local name = "John"
local result = value1 + value2
```

## Input and Output

### Input

**BASIC:**
```basic
INPUT number
INPUT "Enter name: ", name
```

**Lua:**
```lua
local number = io.read("*n")
io.write("Enter name: ")
local name = io.read("*l")
```

### Output

**BASIC:**
```basic
PRINT "Hello, World!"
PRINT number
PRINT "Result: "; result
```

**Lua:**
```lua
print("Hello, World!")
print(number)
print("Result:", result)
```

## Control Structures

### If Statements

**BASIC:**
```basic
IF condition THEN
    ' statements
END IF
```

**Lua:**
```lua
if condition then
    -- statements
end
```

### If-Else Statements

**BASIC:**
```basic
IF condition THEN
    ' statements
ELSE
    ' statements
END IF
```

**Lua:**
```lua
if condition then
    -- statements
else
    -- statements
end
```

### If-Else If-Else

**BASIC:**
```basic
IF condition1 THEN
    ' statements
ELSEIF condition2 THEN
    ' statements
ELSE
    ' statements
END IF
```

**Lua:**
```lua
if condition1 then
    -- statements
elseif condition2 then
    -- statements
else
    -- statements
end
```

### Select Case Statements

**BASIC:**
```basic
SELECT CASE variable
    CASE value1
        ' statements
    CASE value2
        ' statements
    CASE ELSE
        ' statements
END SELECT
```

**Lua:**
```lua
if variable == value1 then
    -- statements
elseif variable == value2 then
    -- statements
else
    -- statements
end
```

## Loops

### For Loops

**BASIC:**
```basic
FOR counter = start TO end STEP increment
    ' statements
NEXT counter
```

**Lua:**
```lua
for counter = start, end, increment do
    -- statements
end
```

### While Loops

**BASIC:**
```basic
WHILE condition
    ' statements
WEND
```

**Lua:**
```lua
while condition do
    -- statements
end
```

### Do-Until Loops

**BASIC:**
```basic
DO
    ' statements
LOOP UNTIL condition
```

**Lua:**
```lua
repeat
    -- statements
until condition
```

## Array Operations

### Array Access

**BASIC:**
```basic
numbers(index) = value
result = numbers(index)
```

**Lua:**
```lua
numbers[index] = value
local result = numbers[index]
```

### Array Traversal

**BASIC:**
```basic
FOR index = 1 TO UBOUND(arrayName)
    ' Process arrayName(index)
NEXT index
```

**Lua:**
```lua
for index = 1, #arrayName do
    -- Process arrayName[index]
end
```

## Functions and Subroutines

### Function Definition

**BASIC:**
```basic
FUNCTION functionName(parameter1, parameter2) AS dataType
    ' statements
    functionName = value
END FUNCTION
```

**Lua:**
```lua
function functionName(parameter1, parameter2)
    -- statements
    return value
end
```

### Subroutine Definition

**BASIC:**
```basic
SUB subroutineName(parameter1, parameter2)
    ' statements
END SUB
```

**Lua:**
```lua
function subroutineName(parameter1, parameter2)
    -- statements
end
```

### Function/Subroutine Call

**BASIC:**
```basic
result = functionName(arg1, arg2)
CALL subroutineName(arg1, arg2)
```

**Lua:**
```lua
local result = functionName(arg1, arg2)
subroutineName(arg1, arg2)
```

## String Operations

### String Length

**BASIC:**
```basic
length = LEN(stringVariable)
```

**Lua:**
```lua
local length = #stringVariable
```

### String Concatenation

**BASIC:**
```basic
fullName = firstName + " " + lastName
```

**Lua:**
```lua
local fullName = firstName .. " " .. lastName
```

### String Functions

**BASIC:**
```basic
leftPart = LEFT$(string, length)
rightPart = RIGHT$(string, length)
middlePart = MID$(string, start, length)
```

**Lua:**
```lua
local leftPart = string.sub(string, 1, length)
local rightPart = string.sub(string, -length)
local middlePart = string.sub(string, start, start + length - 1)
```

## Mathematical Operations

### Basic Operators

**BASIC:**
```basic
result = value1 + value2
result = value1 - value2
result = value1 * value2
result = value1 / value2
result = value1 MOD value2
result = value1 ^ value2
```

**Lua:**
```lua
local result = value1 + value2
local result = value1 - value2
local result = value1 * value2
local result = value1 / value2
local result = value1 % value2
local result = value1 ^ value2
```

### Mathematical Functions

**BASIC:**
```basic
result = ABS(number)
result = SQR(number)
result = INT(number)
result = RND * (max - min) + min
```

**Lua:**
```lua
local result = math.abs(number)
local result = math.sqrt(number)
local result = math.floor(number)
local result = math.random(min, max)
```

## Logical Operators

### Comparison Operators

**BASIC:**
```basic
IF value1 = value2 THEN
IF value1 <> value2 THEN
IF value1 < value2 THEN
IF value1 > value2 THEN
IF value1 <= value2 THEN
IF value1 >= value2 THEN
```

**Lua:**
```lua
if value1 == value2 then
if value1 ~= value2 then
if value1 < value2 then
if value1 > value2 then
if value1 <= value2 then
if value1 >= value2 then
```

### Logical Operators

**BASIC:**
```basic
IF condition1 AND condition2 THEN
IF condition1 OR condition2 THEN
IF NOT condition THEN
```

**Lua:**
```lua
if condition1 and condition2 then
if condition1 or condition2 then
if not condition then
```

## Complete Translation Examples

### Example 1: Simple Calculator

**BASIC:**
```basic
REM SimpleCalculator
REM Basic arithmetic calculator

DIM num1 AS SINGLE
DIM num2 AS SINGLE
DIM operation AS STRING
DIM result AS SINGLE

PRINT "Enter first number: ";
INPUT num1
PRINT "Enter operation (+, -, *, /): ";
INPUT operation
PRINT "Enter second number: ";
INPUT num2

SELECT CASE operation
    CASE "+"
        result = num1 + num2
    CASE "-"
        result = num1 - num2
    CASE "*"
        result = num1 * num2
    CASE "/"
        IF num2 <> 0 THEN
            result = num1 / num2
        ELSE
            PRINT "Error: Division by zero!"
            result = 0
        END IF
    CASE ELSE
        PRINT "Invalid operation!"
        result = 0
END SELECT

PRINT num1; " "; operation; " "; num2; " = "; result
END
```

**Lua:**
```lua
-- SimpleCalculator
-- Basic arithmetic calculator

local num1, num2, operation, result

io.write("Enter first number: ")
num1 = io.read("*n")
io.write("Enter operation (+, -, *, /): ")
operation = io.read("*l")
io.write("Enter second number: ")
num2 = io.read("*n")

if operation == "+" then
    result = num1 + num2
elseif operation == "-" then
    result = num1 - num2
elseif operation == "*" then
    result = num1 * num2
elseif operation == "/" then
    if num2 ~= 0 then
        result = num1 / num2
    else
        print("Error: Division by zero!")
        result = 0
    end
else
    print("Invalid operation!")
    result = 0
end

print(num1, operation, num2, "=", result)
```

### Example 2: Array Search

**BASIC:**
```basic
REM ArraySearch
REM Search for a value in an array

DIM numbers(10) AS INTEGER
DIM searchValue AS INTEGER
DIM position AS INTEGER
DIM i AS INTEGER

' Initialize array
numbers(1) = 23
numbers(2) = 45
numbers(3) = 12
numbers(4) = 67
numbers(5) = 89
numbers(6) = 34
numbers(7) = 56
numbers(8) = 78
numbers(9) = 90
numbers(10) = 11

PRINT "Enter a number to search for: ";
INPUT searchValue

position = LINEAR_SEARCH(numbers(), searchValue)

IF position > 0 THEN
    PRINT "Value"; searchValue; "found at position"; position
ELSE
    PRINT "Value"; searchValue; "not found in array"
END IF
END

FUNCTION LINEAR_SEARCH(arr() AS INTEGER, target AS INTEGER) AS INTEGER
    DIM i AS INTEGER
    
    FOR i = 1 TO 10
        IF arr(i) = target THEN
            LINEAR_SEARCH = i
            EXIT FUNCTION
        END IF
    NEXT i
    
    LINEAR_SEARCH = 0
END FUNCTION
```

**Lua:**
```lua
-- ArraySearch
-- Search for a value in an array

local numbers = {}
local searchValue, position

-- Initialize array
numbers[1] = 23
numbers[2] = 45
numbers[3] = 12
numbers[4] = 67
numbers[5] = 89
numbers[6] = 34
numbers[7] = 56
numbers[8] = 78
numbers[9] = 90
numbers[10] = 11

io.write("Enter a number to search for: ")
searchValue = io.read("*n")

position = linearSearch(numbers, searchValue)

if position > 0 then
    print("Value", searchValue, "found at position", position)
else
    print("Value", searchValue, "not found in array")
end

function linearSearch(arr, target)
    for i = 1, #arr do
        if arr[i] == target then
            return i
        end
    end
    return 0
end
```

## Common Translation Challenges

### 1. Array Bounds
- **BASIC**: Arrays can start at index 0 or 1
- **Lua**: Arrays are 1-indexed by convention

### 2. String Operations
- **BASIC**: Uses `+` for concatenation
- **Lua**: Uses `..` for concatenation

### 3. Function Returns
- **BASIC**: Uses `functionName = value`
- **Lua**: Uses `return value`

### 4. Loop Structures
- **BASIC**: `FOR counter = start TO end`
- **Lua**: `for counter = start, end do`

### 5. Boolean Values
- **BASIC**: `TRUE` and `FALSE`
- **Lua**: `true` and `false`

### 6. Variable Scope
- **BASIC**: Global by default
- **Lua**: Use `local` for local variables

## Best Practices for Translation

1. **Start with Structure**: Translate program structure first
2. **Handle Variables**: Use `local` for all variables
3. **Translate Logic**: Convert control structures systematically
4. **Test Incrementally**: Test each section as you translate
5. **Check Syntax**: Verify Lua syntax
6. **Add Comments**: Include translation notes for complex sections
7. **Validate Input**: Ensure input validation works in Lua
8. **Handle Errors**: Add appropriate error handling

## Testing Your Translation

1. **Compare Outputs**: Ensure both versions produce the same results
2. **Test Edge Cases**: Try boundary conditions and invalid inputs
3. **Check Performance**: Verify the Lua version performs as expected
4. **Debug Differences**: Identify and fix any translation errors
5. **Document Changes**: Note any necessary adaptations for Lua

---

© 2025 Chuck Finch - Fragillidae Software 