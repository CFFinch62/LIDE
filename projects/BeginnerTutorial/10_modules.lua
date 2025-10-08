-- Lesson 10: Modules and Code Organization
-- Learning to organize code into reusable modules

print("--- What are Modules? ---")
-- Modules are a way to organize related functions and data
-- They help keep code organized and reusable
-- In Lua, modules are typically implemented as tables

print("\n--- Creating a Simple Module ---")
-- Create a math utilities module
local math_utils = {}

function math_utils.add(a, b)
    return a + b
end

function math_utils.multiply(a, b)
    return a * b
end

function math_utils.is_even(n)
    return n % 2 == 0
end

-- Module constant
math_utils.PI = 3.14159

-- Use the module
print("Using math_utils module:")
print("5 + 3 =", math_utils.add(5, 3))
print("4 * 7 =", math_utils.multiply(4, 7))
print("Is 8 even?", math_utils.is_even(8))
print("Is 7 even?", math_utils.is_even(7))
print("PI =", math_utils.PI)

print("\n--- String Utilities Module ---")
local string_utils = {}

function string_utils.reverse(str)
    return string.reverse(str)
end

function string_utils.count_words(str)
    local count = 0
    for word in str:gmatch("%S+") do
        count = count + 1
    end
    return count
end

function string_utils.capitalize_first(str)
    return str:sub(1, 1):upper() .. str:sub(2):lower()
end

function string_utils.is_palindrome(str)
    local cleaned = str:lower():gsub("%s", "")
    return cleaned == string.reverse(cleaned)
end

-- Test string utilities
print("String utilities:")
print("Reverse 'hello':", string_utils.reverse("hello"))
print("Word count in 'Hello world from Lua':", string_utils.count_words("Hello world from Lua"))
print("Capitalize 'john':", string_utils.capitalize_first("john"))
print("Is 'racecar' a palindrome?", string_utils.is_palindrome("racecar"))

print("\n--- Module with Private Functions ---")
-- Create a module with both public and private functions
local calculator = {}

-- Private function (local to this scope)
local function validate_numbers(a, b)
    if type(a) ~= "number" or type(b) ~= "number" then
        error("Both arguments must be numbers")
    end
end

-- Public functions
function calculator.add(a, b)
    validate_numbers(a, b)
    return a + b
end

function calculator.subtract(a, b)
    validate_numbers(a, b)
    return a - b
end

function calculator.divide(a, b)
    validate_numbers(a, b)
    if b == 0 then
        error("Cannot divide by zero")
    end
    return a / b
end

-- Test calculator with validation
print("Calculator with validation:")
print("10 + 5 =", calculator.add(10, 5))
print("10 - 3 =", calculator.subtract(10, 3))

-- This would cause an error (commented out):
-- print("10 + 'hello' =", calculator.add(10, "hello"))

print("\n--- Module with State ---")
-- Module that maintains internal state
local counter_module = {}

-- Private state
local count = 0

function counter_module.increment()
    count = count + 1
    return count
end

function counter_module.decrement()
    count = count - 1
    return count
end

function counter_module.get_count()
    return count
end

function counter_module.reset()
    count = 0
    return count
end

-- Test counter module
print("Counter module:")
print("Initial count:", counter_module.get_count())
print("Increment:", counter_module.increment())
print("Increment:", counter_module.increment())
print("Increment:", counter_module.increment())
print("Current count:", counter_module.get_count())
print("Decrement:", counter_module.decrement())
print("Reset:", counter_module.reset())

print("\n--- Factory Pattern for Modules ---")
-- Create multiple instances of a module
function create_bank_account(initial_balance)
    local account = {}
    local balance = initial_balance or 0
    
    function account.deposit(amount)
        if amount > 0 then
            balance = balance + amount
            return balance
        else
            error("Deposit amount must be positive")
        end
    end
    
    function account.withdraw(amount)
        if amount > 0 and amount <= balance then
            balance = balance - amount
            return balance
        else
            error("Invalid withdrawal amount")
        end
    end
    
    function account.get_balance()
        return balance
    end
    
    return account
end

-- Create multiple bank accounts
account1 = create_bank_account(100)
account2 = create_bank_account(50)

print("Bank account example:")
print("Account 1 balance:", account1.get_balance())
print("Account 2 balance:", account2.get_balance())

account1.deposit(25)
account2.withdraw(10)

print("After transactions:")
print("Account 1 balance:", account1.get_balance())
print("Account 2 balance:", account2.get_balance())

print("\n--- Module with Metamethods ---")
-- Advanced: module with special behavior
local vector_module = {}

function vector_module.new(x, y)
    local vector = {x = x or 0, y = y or 0}
    
    -- Set up metamethods for the vector
    local mt = {}
    
    -- Addition of vectors
    mt.__add = function(v1, v2)
        return vector_module.new(v1.x + v2.x, v1.y + v2.y)
    end
    
    -- String representation
    mt.__tostring = function(v)
        return "(" .. v.x .. ", " .. v.y .. ")"
    end
    
    setmetatable(vector, mt)
    return vector
end

-- Test vector module
v1 = vector_module.new(3, 4)
v2 = vector_module.new(1, 2)
v3 = v1 + v2

print("Vector operations:")
print("v1 =", tostring(v1))
print("v2 =", tostring(v2))
print("v1 + v2 =", tostring(v3))

print("\n--- Best Practices for Modules ---")
-- 1. Use local variables for private data and functions
-- 2. Return a table with public interface
-- 3. Use descriptive names for module functions
-- 4. Document your module's purpose and usage
-- 5. Keep modules focused on a single responsibility

-- Example: Well-structured module
local temperature_converter = {}

-- Private helper function
local function validate_temperature(temp, scale)
    if type(temp) ~= "number" then
        error("Temperature must be a number")
    end
    
    if scale == "C" and temp < -273.15 then
        error("Temperature below absolute zero")
    elseif scale == "F" and temp < -459.67 then
        error("Temperature below absolute zero")
    end
end

-- Public functions
function temperature_converter.celsius_to_fahrenheit(celsius)
    validate_temperature(celsius, "C")
    return (celsius * 9/5) + 32
end

function temperature_converter.fahrenheit_to_celsius(fahrenheit)
    validate_temperature(fahrenheit, "F")
    return (fahrenheit - 32) * 5/9
end

function temperature_converter.celsius_to_kelvin(celsius)
    validate_temperature(celsius, "C")
    return celsius + 273.15
end

function temperature_converter.kelvin_to_celsius(kelvin)
    if type(kelvin) ~= "number" or kelvin < 0 then
        error("Invalid Kelvin temperature")
    end
    return kelvin - 273.15
end

-- Test temperature converter
print("Temperature converter:")
print("0°C in Fahrenheit:", temperature_converter.celsius_to_fahrenheit(0))
print("32°F in Celsius:", temperature_converter.fahrenheit_to_celsius(32))
print("25°C in Kelvin:", temperature_converter.celsius_to_kelvin(25))
print("300K in Celsius:", temperature_converter.kelvin_to_celsius(300))

-- Exercise: Create a simple library management module
print("\n--- Exercise: Library Module ---")
-- Create a module that can:
-- 1. Add books to a library
-- 2. Remove books from a library
-- 3. Search for books by title
-- 4. List all books
-- 5. Get the total number of books

-- local library = {}
-- local books = {}  -- Private storage
-- 
-- function library.add_book(title, author)
--     if not title or not author then
--         error("Title and author are required")
--     end
--     
--     local book = {
--         title = title,
--         author = author,
--         id = #books + 1
--     }
--     
--     table.insert(books, book)
--     return book.id
-- end
-- 
-- function library.remove_book(id)
--     for i, book in ipairs(books) do
--         if book.id == id then
--             table.remove(books, i)
--             return true
--         end
--     end
--     return false
-- end
-- 
-- function library.search_by_title(title)
--     local results = {}
--     for _, book in ipairs(books) do
--         if book.title:lower():find(title:lower()) then
--             table.insert(results, book)
--         end
--     end
--     return results
-- end
-- 
-- function library.list_all_books()
--     return books
-- end
-- 
-- function library.get_book_count()
--     return #books
-- end
-- 
-- -- Test the library module
-- print("Testing library module:")
-- library.add_book("The Lua Programming Language", "Roberto Ierusalimschy")
-- library.add_book("Programming in Lua", "Roberto Ierusalimschy")
-- library.add_book("Lua Quick Reference", "Mitchell")
-- 
-- print("Total books:", library.get_book_count())
-- 
-- local lua_books = library.search_by_title("Lua")
-- print("Books with 'Lua' in title:")
-- for _, book in ipairs(lua_books) do
--     print("  " .. book.title .. " by " .. book.author)
-- end 