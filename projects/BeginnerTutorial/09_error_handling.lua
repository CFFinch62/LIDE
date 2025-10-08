-- Lesson 9: Error Handling and Debugging
-- Learning to handle errors gracefully and debug your code

print("--- Understanding Errors ---")
-- Common types of errors in Lua:
-- 1. Syntax errors (code structure problems)
-- 2. Runtime errors (problems during execution)
-- 3. Logic errors (code runs but produces wrong results)

-- Example of a runtime error (commented out to prevent crash)
-- print(unknown_variable)  -- Error: attempt to access undefined variable

print("\n--- Using pcall (Protected Call) ---")
-- pcall runs a function and catches any errors
function risky_function()
    error("Something went wrong!")  -- Deliberately cause an error
end

-- Without pcall - this would crash the program
-- risky_function()

-- With pcall - catches the error
success, result = pcall(risky_function)
if success then
    print("Function succeeded:", result)
else
    print("Function failed:", result)
end

print("\n--- Safe Division Function ---")
function safe_divide(a, b)
    if b == 0 then
        error("Cannot divide by zero")
    end
    return a / b
end

-- Test safe division with pcall
function test_division(x, y)
    local success, result = pcall(safe_divide, x, y)
    if success then
        print(x .. " / " .. y .. " = " .. result)
    else
        print("Error: " .. result)
    end
end

test_division(10, 2)
test_division(10, 0)
test_division(15, 3)

print("\n--- Input Validation ---")
function validate_age(age)
    -- Check if age is a number
    if type(age) ~= "number" then
        error("Age must be a number")
    end
    
    -- Check if age is in valid range
    if age < 0 then
        error("Age cannot be negative")
    end
    
    if age > 150 then
        error("Age seems unrealistic")
    end
    
    return true
end

function process_age(age)
    local success, result = pcall(validate_age, age)
    if success then
        print("Valid age:", age)
        if age >= 18 then
            print("You are an adult")
        else
            print("You are a minor")
        end
    else
        print("Invalid age:", result)
    end
end

-- Test with different inputs
process_age(25)
process_age(-5)
process_age("twenty")
process_age(200)

print("\n--- Using assert ---")
-- assert checks a condition and raises an error if it's false
function calculate_square_root(number)
    assert(type(number) == "number", "Input must be a number")
    assert(number >= 0, "Cannot calculate square root of negative number")
    return math.sqrt(number)
end

-- Test assert function
function test_sqrt(num)
    local success, result = pcall(calculate_square_root, num)
    if success then
        print("Square root of " .. num .. " = " .. result)
    else
        print("Error: " .. result)
    end
end

test_sqrt(16)
test_sqrt(-4)
test_sqrt("hello")

print("\n--- Custom Error Messages ---")
function read_file_safely(filename)
    -- Simulate file reading (this is just an example)
    if filename == "nonexistent.txt" then
        error("File not found: " .. filename, 2)  -- Level 2 error (caller's fault)
    elseif filename == "protected.txt" then
        error("Permission denied: " .. filename, 2)
    else
        return "File contents of " .. filename
    end
end

function try_read_file(filename)
    local success, result = pcall(read_file_safely, filename)
    if success then
        print("File read successfully:", result)
    else
        print("Failed to read file:", result)
    end
end

try_read_file("document.txt")
try_read_file("nonexistent.txt")
try_read_file("protected.txt")

print("\n--- Debugging Techniques ---")
-- 1. Print debugging
function debug_function(x, y)
    print("DEBUG: Entering function with x=" .. x .. ", y=" .. y)
    
    local result = x * y
    print("DEBUG: Calculated result=" .. result)
    
    if result > 100 then
        print("DEBUG: Result is large")
        result = result / 2
        print("DEBUG: Adjusted result=" .. result)
    end
    
    print("DEBUG: Returning result=" .. result)
    return result
end

debug_function(10, 15)

-- 2. Type checking
function safe_string_operation(str)
    print("DEBUG: Input type is", type(str))
    
    if type(str) ~= "string" then
        error("Expected string, got " .. type(str))
    end
    
    return string.upper(str)
end

local success, result = pcall(safe_string_operation, "hello")
if success then
    print("Result:", result)
else
    print("Error:", result)
end

print("\n--- Error Recovery ---")
-- Sometimes you can recover from errors
function robust_calculator(operation, a, b)
    -- Validate inputs
    if type(a) ~= "number" then
        a = tonumber(a) or 0  -- Try to convert, default to 0
        print("Warning: Converted first argument to number:", a)
    end
    
    if type(b) ~= "number" then
        b = tonumber(b) or 0  -- Try to convert, default to 0
        print("Warning: Converted second argument to number:", b)
    end
    
    -- Perform operation
    if operation == "add" then
        return a + b
    elseif operation == "subtract" then
        return a - b
    elseif operation == "multiply" then
        return a * b
    elseif operation == "divide" then
        if b == 0 then
            print("Warning: Division by zero, returning infinity")
            return math.huge
        end
        return a / b
    else
        error("Unknown operation: " .. tostring(operation))
    end
end

-- Test robust calculator
print("Robust calculator tests:")
print("5 + 3 =", robust_calculator("add", 5, 3))
print("'10' - '2' =", robust_calculator("subtract", "10", "2"))
print("7 / 0 =", robust_calculator("divide", 7, 0))

local success, result = pcall(robust_calculator, "power", 2, 3)
if not success then
    print("Error:", result)
end

print("\n--- Best Practices for Error Handling ---")
-- 1. Always validate input parameters
-- 2. Use descriptive error messages
-- 3. Handle errors at the appropriate level
-- 4. Don't ignore errors silently
-- 5. Use pcall for operations that might fail

-- Example: Safe table access
function safe_table_get(table, key, default)
    if type(table) ~= "table" then
        return default
    end
    
    local value = table[key]
    if value == nil then
        return default
    end
    
    return value
end

-- Test safe table access
person = {name = "John", age = 30}
print("Name:", safe_table_get(person, "name", "Unknown"))
print("Job:", safe_table_get(person, "job", "Unemployed"))
print("From nil:", safe_table_get(nil, "anything", "Default"))

-- Exercise: Create a function that safely converts a string to a number
-- It should return the number if successful, or a default value if it fails
print("\n--- Exercise: Safe Number Conversion ---")
-- function safe_tonumber(str, default)
--     default = default or 0
--     
--     if type(str) ~= "string" then
--         return default
--     end
--     
--     local num = tonumber(str)
--     if num == nil then
--         return default
--     end
--     
--     return num
-- end
-- 
-- -- Test the function
-- print("'123' ->", safe_tonumber("123"))
-- print("'abc' ->", safe_tonumber("abc", -1))
-- print("'45.67' ->", safe_tonumber("45.67"))
-- print("nil ->", safe_tonumber(nil, 999)) 