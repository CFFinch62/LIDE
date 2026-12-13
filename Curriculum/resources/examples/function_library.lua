-- ============================================================================
-- FUNCTION LIBRARY
-- ============================================================================
-- This program demonstrates common mathematical functions
-- Shows: Function definitions, mathematical operations, modular programming
-- ============================================================================

print("=== Function Library ===")
print("")

-- Mathematical Functions
local function factorial(n)
    if n < 0 then
        return nil
    elseif n == 0 or n == 1 then
        return 1
    else
        local result = 1
        for i = 2, n do
            result = result * i
        end
        return result
    end
end

local function isPrime(n)
    if n < 2 then
        return false
    end
    if n == 2 then
        return true
    end
    if n % 2 == 0 then
        return false
    end
    
    for i = 3, math.sqrt(n), 2 do
        if n % i == 0 then
            return false
        end
    end
    return true
end

local function gcd(a, b)
    while b ~= 0 do
        a, b = b, a % b
    end
    return a
end

local function lcm(a, b)
    return (a * b) / gcd(a, b)
end

local function fibonacci(n)
    if n <= 0 then
        return 0
    elseif n == 1 then
        return 1
    else
        local a, b = 0, 1
        for i = 2, n do
            a, b = b, a + b
        end
        return b
    end
end

local function isPerfectSquare(n)
    if n < 0 then
        return false
    end
    local root = math.floor(math.sqrt(n))
    return root * root == n
end

local function sumDigits(n)
    local sum = 0
    n = math.abs(n)
    while n > 0 do
        sum = sum + (n % 10)
        n = math.floor(n / 10)
    end
    return sum
end

local function reverseNumber(n)
    local reversed = 0
    local original = math.abs(n)
    while original > 0 do
        reversed = reversed * 10 + (original % 10)
        original = math.floor(original / 10)
    end
    return n < 0 and -reversed or reversed
end

-- Statistical Functions
local function mean(arr)
    local sum = 0
    for i = 1, #arr do
        sum = sum + arr[i]
    end
    return sum / #arr
end

local function median(arr)
    local sorted = {}
    for i = 1, #arr do
        sorted[i] = arr[i]
    end
    
    -- Simple bubble sort
    for i = 1, #sorted - 1 do
        for j = 1, #sorted - i do
            if sorted[j] > sorted[j + 1] then
                sorted[j], sorted[j + 1] = sorted[j + 1], sorted[j]
            end
        end
    end
    
    local n = #sorted
    if n % 2 == 0 then
        return (sorted[n / 2] + sorted[n / 2 + 1]) / 2
    else
        return sorted[(n + 1) / 2]
    end
end

local function standardDeviation(arr)
    local avg = mean(arr)
    local sumSquares = 0
    for i = 1, #arr do
        sumSquares = sumSquares + (arr[i] - avg) ^ 2
    end
    return math.sqrt(sumSquares / #arr)
end

-- Utility Functions
local function isPalindrome(str)
    local len = #str
    for i = 1, math.floor(len / 2) do
        if str:sub(i, i) ~= str:sub(len - i + 1, len - i + 1) then
            return false
        end
    end
    return true
end

local function countVowels(str)
    local count = 0
    local vowels = "aeiouAEIOU"
    for i = 1, #str do
        if vowels:find(str:sub(i, i)) then
            count = count + 1
        end
    end
    return count
end

local function isLeapYear(year)
    return (year % 4 == 0 and year % 100 ~= 0) or (year % 400 == 0)
end

-- Demonstration
print("=== Mathematical Functions ===")

-- Test factorial
print(string.format("Factorial of 5: %d", factorial(5)))
print(string.format("Factorial of 0: %d", factorial(0)))

-- Test prime numbers
print("Prime numbers up to 20:")
for i = 1, 20 do
    if isPrime(i) then
        io.write(i .. " ")
    end
end
print()

-- Test GCD and LCM
print(string.format("GCD of 48 and 18: %d", gcd(48, 18)))
print(string.format("LCM of 12 and 18: %d", lcm(12, 18)))

-- Test Fibonacci
print("First 10 Fibonacci numbers:")
for i = 0, 9 do
    io.write(fibonacci(i) .. " ")
end
print()

-- Test perfect squares
print("Perfect squares up to 100:")
for i = 1, 10 do
    if isPerfectSquare(i * i) then
        io.write((i * i) .. " ")
    end
end
print()

print("")
print("=== Statistical Functions ===")

-- Test with sample data
local data = {85, 92, 78, 95, 88, 76, 91, 83, 89, 87}
print("Sample data:")
for i = 1, #data do
    io.write(data[i] .. " ")
end
print()

print(string.format("Mean: %.2f", mean(data)))
print(string.format("Median: %.2f", median(data)))
print(string.format("Standard Deviation: %.2f", standardDeviation(data)))

print("")
print("=== Utility Functions ===")

-- Test palindrome
print(string.format("Is 'racecar' a palindrome? %s", isPalindrome("racecar") and "Yes" or "No"))
print(string.format("Is 'hello' a palindrome? %s", isPalindrome("hello") and "Yes" or "No"))

-- Test vowel counting
print(string.format("Vowels in 'hello world': %d", countVowels("hello world")))

-- Test leap year
print("Leap years between 2000 and 2020:")
for year = 2000, 2020 do
    if isLeapYear(year) then
        io.write(year .. " ")
    end
end
print()

-- Test digit operations
print(string.format("Sum of digits in 12345: %d", sumDigits(12345)))
print(string.format("Reverse of 12345: %d", reverseNumber(12345)))

print("")
print("Function library demonstration complete!")

-- ============================================================================
-- EXPECTED OUTPUT:
-- === Function Library ===
--
-- === Mathematical Functions ===
-- Factorial of 5: 120
-- Factorial of 0: 1
-- Prime numbers up to 20: 2 3 5 7 11 13 17 19
-- GCD of 48 and 18: 6
-- LCM of 12 and 18: 36
-- First 10 Fibonacci numbers: 0 1 1 2 3 5 8 13 21 34
-- Perfect squares up to 100: 1 4 9 16 25 36 49 64 81 100
--
-- === Statistical Functions ===
-- Sample data:
-- 85 92 78 95 88 76 91 83 89 87
-- Mean: 86.40
-- Median: 87.50
-- Standard Deviation: 5.94
--
-- === Utility Functions ===
-- Is 'racecar' a palindrome? Yes
-- Is 'hello' a palindrome? No
-- Vowels in 'hello world': 3
-- Leap years between 2000 and 2020: 2000 2004 2008 2012 2016 2020
-- Sum of digits in 12345: 15
-- Reverse of 12345: 54321
--
-- Function library demonstration complete!
-- ============================================================================ 