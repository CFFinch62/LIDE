-- ============================================================================
-- ARRAY BASICS
-- ============================================================================
-- This program demonstrates basic table (array) operations
-- Shows: Table declaration, initialization, access, modification
-- ============================================================================

print("=== Array Basics Demonstration ===")

-- Initialize tables (arrays in Lua)
local numbers = {}
local names = {}
local scores = {}

-- Initialize number table
print("")
print("1. Number Table Operations:")
for i = 1, 10 do
    numbers[i] = i * 2
end

print("Table initialized with even numbers:")
for i = 1, 10 do
    io.write(numbers[i] .. " ")
end
print()

-- Modify specific elements
numbers[3] = 99
numbers[7] = numbers[7] + 10
print("After modifications:")
for i = 1, 10 do
    io.write(numbers[i] .. " ")
end
print()

-- Initialize string table
print("")
print("2. String Table Operations:")
names[1] = "Alice"
names[2] = "Bob"
names[3] = "Charlie"
names[4] = "Diana"
names[5] = "Eve"

print("Names table:")
for i = 1, 5 do
    print(string.format("Position %d: %s", i, names[i]))
end

-- String concatenation
print(string.format("First and last names combined: %s and %s", names[1], names[5]))

-- Initialize real number table
print("")
print("3. Real Number Table Operations:")
math.randomseed(os.time())
for i = 1, 8 do
    scores[i] = math.random(60, 100)  -- Random scores 60-100
end

print("Random scores:")
for i = 1, 8 do
    print(string.format("Student %d: %.1f", i, scores[i]))
end

-- Table statistics
local sum = 0
local max = scores[1]
local min = scores[1]

for i = 1, 8 do
    sum = sum + scores[i]
    if scores[i] > max then
        max = scores[i]
    end
    if scores[i] < min then
        min = scores[i]
    end
end

local average = sum / 8

print("")
print("Score Statistics:")
print(string.format("Average: %.2f", average))
print(string.format("Highest: %.1f", max))
print(string.format("Lowest: %.1f", min))
print(string.format("Range: %.1f", max - min))

-- Table copying
print("")
print("4. Table Copying:")
local copy = {}

print("Copying numbers table to copy table:")
for i = 1, 10 do
    copy[i] = numbers[i]
end

print("Original table:")
for i = 1, 10 do
    io.write(numbers[i] .. " ")
end
print()

print("Copied table:")
for i = 1, 10 do
    io.write(copy[i] .. " ")
end
print()

-- Table reversal
print("")
print("5. Table Reversal:")
local reversed = {}

for i = 1, 10 do
    reversed[i] = numbers[11 - i]
end

print("Original table:")
for i = 1, 10 do
    io.write(numbers[i] .. " ")
end
print()

print("Reversed table:")
for i = 1, 10 do
    io.write(reversed[i] .. " ")
end
print()

-- Table searching
print("")
print("6. Table Searching:")
local searchValue = 99
local found = false
local position = 0

for i = 1, 10 do
    if numbers[i] == searchValue then
        found = true
        position = i
        break
    end
end

if found then
    print(string.format("Value %d found at position %d", searchValue, position))
else
    print(string.format("Value %d not found in table", searchValue))
end

print("Array basics demonstration complete!")

-- ============================================================================
-- EXPECTED OUTPUT:
-- === Array Basics Demonstration ===
--
-- 1. Number Table Operations:
-- Table initialized with even numbers:
-- 2 4 6 8 10 12 14 16 18 20
-- After modifications:
-- 2 4 99 8 10 12 24 16 18 20
--
-- 2. String Table Operations:
-- Names table:
-- Position 1: Alice
-- Position 2: Bob
-- Position 3: Charlie
-- Position 4: Diana
-- Position 5: Eve
-- First and last names combined: Alice and Eve
--
-- 3. Real Number Table Operations:
-- Random scores:
-- Student 1: 87.3
-- Student 2: 92.1
-- Student 3: 78.9
-- Student 4: 95.6
-- Student 5: 83.2
-- Student 6: 89.7
-- Student 7: 91.4
-- Student 8: 76.8
--
-- Score Statistics:
-- Average: 86.88
-- Highest: 95.6
-- Lowest: 76.8
-- Range: 18.8
--
-- 4. Table Copying:
-- Copying numbers table to copy table:
-- Original table:
-- 2 4 99 8 10 12 24 16 18 20
-- Copied table:
-- 2 4 99 8 10 12 24 16 18 20
--
-- 5. Table Reversal:
-- Original table:
-- 2 4 99 8 10 12 24 16 18 20
-- Reversed table:
-- 20 18 16 24 12 10 8 99 4 2
--
-- 6. Table Searching:
-- Value 99 found at position 3
-- Array basics demonstration complete!
-- ============================================================================ 