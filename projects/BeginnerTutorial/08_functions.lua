-- Lesson 8: Functions
-- Functions are reusable blocks of code

print("--- Basic Function Definition ---")
-- Define a simple function
function greet()
    print("Hello from a function!")
end

-- Call the function
greet()

print("\n--- Functions with Parameters ---")
function greet_person(name)
    print("Hello, " .. name .. "!")
end

greet_person("Alice")
greet_person("Bob")

-- Multiple parameters
function add_numbers(a, b)
    local result = a + b
    print(a .. " + " .. b .. " = " .. result)
end

add_numbers(5, 3)
add_numbers(10, 7)

print("\n--- Functions with Return Values ---")
function multiply(x, y)
    return x * y
end

result = multiply(4, 6)
print("4 * 6 =", result)

-- Function with multiple return values
function divide_with_remainder(dividend, divisor)
    local quotient = math.floor(dividend / divisor)
    local remainder = dividend % divisor
    return quotient, remainder
end

q, r = divide_with_remainder(17, 5)
print("17 ÷ 5 = " .. q .. " remainder " .. r)

print("\n--- Local Variables in Functions ---")
function demonstrate_scope()
    local local_var = "I'm local to this function"
    print(local_var)
end

demonstrate_scope()
-- print(local_var)  -- This would cause an error - variable doesn't exist here

-- Global vs Local
global_var = "I'm global"

function scope_example()
    local local_var = "I'm local"
    global_var = "I'm modified global"
    print("Inside function - Local:", local_var)
    print("Inside function - Global:", global_var)
end

print("Before function call - Global:", global_var)
scope_example()
print("After function call - Global:", global_var)

print("\n--- Default Parameters ---")
function greet_with_title(name, title)
    title = title or "Mr./Ms."  -- Default value if title is nil
    print("Hello, " .. title .. " " .. name)
end

greet_with_title("Smith", "Dr.")
greet_with_title("Johnson")  -- Uses default title

print("\n--- Variable Number of Arguments ---")
function sum_all(...)
    local args = {...}  -- Pack arguments into a table
    local total = 0
    for i = 1, #args do
        total = total + args[i]
    end
    return total
end

print("Sum of 1, 2, 3:", sum_all(1, 2, 3))
print("Sum of 10, 20, 30, 40:", sum_all(10, 20, 30, 40))

print("\n--- Functions as Variables ---")
-- Functions are first-class values in Lua
function say_hello()
    return "Hello!"
end

-- Assign function to a variable
my_function = say_hello
print(my_function())

-- Anonymous function
square = function(x)
    return x * x
end

print("Square of 5:", square(5))

print("\n--- Higher-Order Functions ---")
-- Functions that take other functions as parameters
function apply_operation(a, b, operation)
    return operation(a, b)
end

function add(x, y)
    return x + y
end

function subtract(x, y)
    return x - y
end

result1 = apply_operation(10, 3, add)
result2 = apply_operation(10, 3, subtract)
print("10 + 3 =", result1)
print("10 - 3 =", result2)

print("\n--- Recursive Functions ---")
-- Function that calls itself
function factorial(n)
    if n <= 1 then
        return 1
    else
        return n * factorial(n - 1)
    end
end

print("Factorial of 5:", factorial(5))
print("Factorial of 6:", factorial(6))

-- Fibonacci using recursion
function fibonacci(n)
    if n <= 2 then
        return 1
    else
        return fibonacci(n - 1) + fibonacci(n - 2)
    end
end

print("Fibonacci sequence (first 8 numbers):")
for i = 1, 8 do
    print("F(" .. i .. ") =", fibonacci(i))
end

print("\n--- Closures ---")
-- Functions that capture variables from their environment
function create_counter()
    local count = 0
    return function()
        count = count + 1
        return count
    end
end

counter1 = create_counter()
counter2 = create_counter()

print("Counter1:", counter1())  -- 1
print("Counter1:", counter1())  -- 2
print("Counter2:", counter2())  -- 1
print("Counter1:", counter1())  -- 3

print("\n--- Practical Examples ---")

-- Calculator function
function calculator(operation, a, b)
    if operation == "add" then
        return a + b
    elseif operation == "subtract" then
        return a - b
    elseif operation == "multiply" then
        return a * b
    elseif operation == "divide" then
        if b ~= 0 then
            return a / b
        else
            return nil, "Cannot divide by zero"
        end
    else
        return nil, "Unknown operation"
    end
end

print("Calculator examples:")
print("5 + 3 =", calculator("add", 5, 3))
print("10 - 4 =", calculator("subtract", 10, 4))
print("6 * 7 =", calculator("multiply", 6, 7))

result, error = calculator("divide", 15, 3)
if result then
    print("15 / 3 =", result)
else
    print("Error:", error)
end

-- String utility functions
function is_palindrome(str)
    local cleaned = string.lower(str):gsub("%s", "")  -- Remove spaces and lowercase
    local reversed = string.reverse(cleaned)
    return cleaned == reversed
end

print("\nPalindrome check:")
print("'racecar' is palindrome:", is_palindrome("racecar"))
print("'hello' is palindrome:", is_palindrome("hello"))
print("'A man a plan a canal Panama' is palindrome:", is_palindrome("A man a plan a canal Panama"))

-- Exercise: Create a function that finds the maximum value in a table
print("\n--- Exercise: Find Maximum ---")
-- function find_max(numbers)
--     if #numbers == 0 then
--         return nil
--     end
--     
--     local max = numbers[1]
--     for i = 2, #numbers do
--         if numbers[i] > max then
--             max = numbers[i]
--         end
--     end
--     return max
-- end
-- 
-- test_numbers = {3, 7, 2, 9, 1, 8, 4}
-- print("Numbers:", table.concat(test_numbers, ", "))
-- print("Maximum:", find_max(test_numbers)) 