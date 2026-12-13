-- ============================================================================
-- LINEAR SEARCH
-- ============================================================================
-- This program demonstrates linear search algorithm
-- Shows: Table searching, algorithm implementation, user interaction
-- ============================================================================

print("=== Linear Search Algorithm ===")
print("")

-- Initialize table with random numbers
local numbers = {}
print("Initializing table with random numbers...")
math.randomseed(os.time())
for i = 1, 10 do
    numbers[i] = math.random(1, 100)
end

print("Table contents:")
for i = 1, 10 do
    io.write(numbers[i] .. " ")
end
print()
print("")

-- Get search value from user
io.write("Enter a number to search for: ")
local searchValue = tonumber(io.read())

-- Perform linear search
local found = false
local position = 0

print("")
print(string.format("Searching for %d...", searchValue))
print("")

for i = 1, 10 do
    io.write(string.format("Checking position %d: %d", i, numbers[i]))
    if numbers[i] == searchValue then
        found = true
        position = i
        print(" - FOUND!")
        break
    else
        print(" - Not found")
    end
end

print("")
if found then
    print(string.format("SUCCESS: Value %d found at position %d", searchValue, position))
else
    print(string.format("NOT FOUND: Value %d is not in the table", searchValue))
end

-- Demonstrate multiple searches
print("")
print("=== Multiple Search Demonstration ===")
local searchValues = {}
local results = {}

-- Get multiple search values
for i = 1, 5 do
    io.write(string.format("Enter search value %d: ", i))
    searchValues[i] = tonumber(io.read())
end

print("")
print("Search Results:")
print("Value    Position")
print("-----    --------")

-- Function to perform linear search
local function linearSearch(arr, size, target)
    for i = 1, size do
        if arr[i] == target then
            return i
        end
    end
    return 0  -- Not found
end

-- Function to count comparisons
local function countComparisons(arr, size, target)
    local count = 0
    for i = 1, size do
        count = count + 1
        if arr[i] == target then
            break
        end
    end
    return count
end

for i = 1, 5 do
    results[i] = linearSearch(numbers, 10, searchValues[i])
    if results[i] > 0 then
        print(string.format("%d       %d", searchValues[i], results[i]))
    else
        print(string.format("%d       Not found", searchValues[i]))
    end
end

-- Performance analysis
print("")
print("=== Performance Analysis ===")
local totalComparisons = 0
for i = 1, 5 do
    totalComparisons = totalComparisons + countComparisons(numbers, 10, searchValues[i])
end

local averageComparisons = totalComparisons / 5
print(string.format("Total comparisons made: %d", totalComparisons))
print(string.format("Average comparisons per search: %.2f", averageComparisons))

print("")
print("Linear search demonstration complete!")

-- ============================================================================
-- EXPECTED OUTPUT:
-- === Linear Search Algorithm ===
--
-- Initializing table with random numbers...
-- Table contents:
-- 64 34 25 12 22 11 90 87 45 33
--
-- Enter a number to search for: 25
--
-- Searching for 25...
--
-- Checking position 1: 64 - Not found
-- Checking position 2: 34 - Not found
-- Checking position 3: 25 - FOUND!
--
-- SUCCESS: Value 25 found at position 3
--
-- === Multiple Search Demonstration ===
-- Enter search value 1: 90
-- Enter search value 2: 99
-- Enter search value 3: 11
-- Enter search value 4: 64
-- Enter search value 5: 50
--
-- Search Results:
-- Value    Position
-- -----    --------
-- 90       7
-- 99       Not found
-- 11       6
-- 64       1
-- 50       Not found
--
-- === Performance Analysis ===
-- Total comparisons made: 25
-- Average comparisons per search: 5.00
--
-- Linear search demonstration complete!
-- ============================================================================ 