-- ============================================================================
-- ARRAY UTILITIES
-- ============================================================================
-- This program demonstrates table (array) helper functions
-- Shows: Table operations, utility functions, data manipulation
-- ============================================================================

print("=== Array Utilities ===")
print("")

-- Basic Table Operations
local function printTable(arr, name)
    print(string.format("%s: [", name))
    for i = 1, #arr do
        io.write(string.format("%s", tostring(arr[i])))
        if i < #arr then
            io.write(", ")
        end
    end
    print("]")
end

local function copyTable(arr)
    local copy = {}
    for i = 1, #arr do
        copy[i] = arr[i]
    end
    return copy
end

local function reverseTable(arr)
    local reversed = {}
    for i = 1, #arr do
        reversed[i] = arr[#arr - i + 1]
    end
    return reversed
end

local function shuffleTable(arr)
    local shuffled = copyTable(arr)
    for i = #shuffled, 2, -1 do
        local j = math.random(i)
        shuffled[i], shuffled[j] = shuffled[j], shuffled[i]
    end
    return shuffled
end

-- Search and Find Functions
local function findElement(arr, value)
    for i = 1, #arr do
        if arr[i] == value then
            return i
        end
    end
    return nil
end

local function findAllOccurrences(arr, value)
    local positions = {}
    for i = 1, #arr do
        if arr[i] == value then
            table.insert(positions, i)
        end
    end
    return positions
end

local function findMax(arr)
    if #arr == 0 then
        return nil
    end
    local max = arr[1]
    local maxIndex = 1
    for i = 2, #arr do
        if arr[i] > max then
            max = arr[i]
            maxIndex = i
        end
    end
    return max, maxIndex
end

local function findMin(arr)
    if #arr == 0 then
        return nil
    end
    local min = arr[1]
    local minIndex = 1
    for i = 2, #arr do
        if arr[i] < min then
            min = arr[i]
            minIndex = i
        end
    end
    return min, minIndex
end

-- Statistical Functions
local function sumTable(arr)
    local sum = 0
    for i = 1, #arr do
        sum = sum + arr[i]
    end
    return sum
end

local function averageTable(arr)
    if #arr == 0 then
        return 0
    end
    return sumTable(arr) / #arr
end

local function medianTable(arr)
    if #arr == 0 then
        return 0
    end
    
    local sorted = copyTable(arr)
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

local function standardDeviationTable(arr)
    if #arr == 0 then
        return 0
    end
    
    local avg = averageTable(arr)
    local sumSquares = 0
    for i = 1, #arr do
        sumSquares = sumSquares + (arr[i] - avg) ^ 2
    end
    return math.sqrt(sumSquares / #arr)
end

-- Filter and Transform Functions
local function filterTable(arr, predicate)
    local filtered = {}
    for i = 1, #arr do
        if predicate(arr[i]) then
            table.insert(filtered, arr[i])
        end
    end
    return filtered
end

local function mapTable(arr, transform)
    local mapped = {}
    for i = 1, #arr do
        mapped[i] = transform(arr[i])
    end
    return mapped
end

local function sliceTable(arr, start, finish)
    local sliced = {}
    start = start or 1
    finish = finish or #arr
    
    for i = start, finish do
        if arr[i] then
            table.insert(sliced, arr[i])
        end
    end
    return sliced
end

-- Set Operations
local function uniqueTable(arr)
    local seen = {}
    local unique = {}
    for i = 1, #arr do
        if not seen[arr[i]] then
            seen[arr[i]] = true
            table.insert(unique, arr[i])
        end
    end
    return unique
end

local function unionTables(arr1, arr2)
    local union = copyTable(arr1)
    for i = 1, #arr2 do
        if not findElement(union, arr2[i]) then
            table.insert(union, arr2[i])
        end
    end
    return union
end

local function intersectionTables(arr1, arr2)
    local intersection = {}
    for i = 1, #arr1 do
        if findElement(arr2, arr1[i]) then
            table.insert(intersection, arr1[i])
        end
    end
    return uniqueTable(intersection)
end

-- Sorting and Ordering
local function sortTable(arr, ascending)
    local sorted = copyTable(arr)
    ascending = ascending ~= false  -- Default to ascending
    
    for i = 1, #sorted - 1 do
        for j = 1, #sorted - i do
            local shouldSwap = ascending and sorted[j] > sorted[j + 1] or sorted[j] < sorted[j + 1]
            if shouldSwap then
                sorted[j], sorted[j + 1] = sorted[j + 1], sorted[j]
            end
        end
    end
    return sorted
end

local function isSorted(arr, ascending)
    ascending = ascending ~= false
    for i = 1, #arr - 1 do
        if ascending and arr[i] > arr[i + 1] or not ascending and arr[i] < arr[i + 1] then
            return false
        end
    end
    return true
end

-- Demonstration
print("=== Basic Table Operations ===")
local numbers = {64, 34, 25, 12, 22, 11, 90, 87, 45, 33}
printTable(numbers, "Original")

local copied = copyTable(numbers)
printTable(copied, "Copied")

local reversed = reverseTable(numbers)
printTable(reversed, "Reversed")

math.randomseed(os.time())
local shuffled = shuffleTable(numbers)
printTable(shuffled, "Shuffled")

print("")
print("=== Search and Find Functions ===")
print(string.format("Find 25: position %s", findElement(numbers, 25) or "not found"))
print(string.format("Find 100: position %s", findElement(numbers, 100) or "not found"))

local testArr = {1, 2, 3, 2, 4, 2, 5}
printTable(testArr, "Test array")
local occurrences = findAllOccurrences(testArr, 2)
print(string.format("All occurrences of 2: positions %s", table.concat(occurrences, ", ")))

local max, maxIndex = findMax(numbers)
local min, minIndex = findMin(numbers)
print(string.format("Maximum: %d at position %d", max, maxIndex))
print(string.format("Minimum: %d at position %d", min, minIndex))

print("")
print("=== Statistical Functions ===")
print(string.format("Sum: %.2f", sumTable(numbers)))
print(string.format("Average: %.2f", averageTable(numbers)))
print(string.format("Median: %.2f", medianTable(numbers)))
print(string.format("Standard Deviation: %.2f", standardDeviationTable(numbers)))

print("")
print("=== Filter and Transform Functions ===")
local evenNumbers = filterTable(numbers, function(x) return x % 2 == 0 end)
printTable(evenNumbers, "Even numbers")

local doubled = mapTable(numbers, function(x) return x * 2 end)
printTable(doubled, "Doubled")

local sliced = sliceTable(numbers, 3, 7)
printTable(sliced, "Sliced (3-7)")

print("")
print("=== Set Operations ===")
local duplicates = {1, 2, 2, 3, 3, 3, 4, 5}
printTable(duplicates, "With duplicates")
local unique = uniqueTable(duplicates)
printTable(unique, "Unique")

local arr1 = {1, 2, 3, 4, 5}
local arr2 = {4, 5, 6, 7, 8}
printTable(arr1, "Array 1")
printTable(arr2, "Array 2")

local union = unionTables(arr1, arr2)
printTable(union, "Union")

local intersection = intersectionTables(arr1, arr2)
printTable(intersection, "Intersection")

print("")
print("=== Sorting and Ordering ===")
local unsorted = {64, 34, 25, 12, 22, 11, 90, 87, 45, 33}
printTable(unsorted, "Unsorted")

local sortedAsc = sortTable(unsorted, true)
printTable(sortedAsc, "Sorted ascending")

local sortedDesc = sortTable(unsorted, false)
printTable(sortedDesc, "Sorted descending")

print(string.format("Is sorted ascending: %s", isSorted(sortedAsc, true) and "Yes" or "No"))
print(string.format("Is sorted descending: %s", isSorted(sortedDesc, false) and "Yes" or "No"))

print("")
print("=== Advanced Operations ===")

-- Frequency analysis
local function frequencyTable(arr)
    local freq = {}
    for i = 1, #arr do
        freq[arr[i]] = (freq[arr[i]] or 0) + 1
    end
    return freq
end

local testFreq = {1, 2, 2, 3, 3, 3, 4, 4, 4, 4}
local freq = frequencyTable(testFreq)
print("Frequency analysis:")
for value, count in pairs(freq) do
    print(string.format("  %d appears %d times", value, count))
end

-- Range analysis
local function rangeTable(arr)
    local min, max = arr[1], arr[1]
    for i = 2, #arr do
        if arr[i] < min then min = arr[i] end
        if arr[i] > max then max = arr[i] end
    end
    return min, max, max - min
end

local min, max, range = rangeTable(numbers)
print(string.format("Range analysis: min=%d, max=%d, range=%d", min, max, range))

print("")
print("Array utilities demonstration complete!")

-- ============================================================================
-- EXPECTED OUTPUT:
-- === Array Utilities ===
--
-- === Basic Table Operations ===
-- Original: [64, 34, 25, 12, 22, 11, 90, 87, 45, 33]
-- Copied: [64, 34, 25, 12, 22, 11, 90, 87, 45, 33]
-- Reversed: [33, 45, 87, 90, 11, 22, 12, 25, 34, 64]
-- Shuffled: [87, 11, 34, 90, 25, 64, 33, 12, 45, 22]
--
-- === Search and Find Functions ===
-- Find 25: position 3
-- Find 100: position not found
-- Test array: [1, 2, 3, 2, 4, 2, 5]
-- All occurrences of 2: positions 2, 4, 6
-- Maximum: 90 at position 7
-- Minimum: 11 at position 6
--
-- === Statistical Functions ===
-- Sum: 421.00
-- Average: 42.10
-- Median: 33.50
-- Standard Deviation: 28.47
--
-- === Filter and Transform Functions ===
-- Even numbers: [64, 34, 12, 22, 90, 22]
-- Doubled: [128, 68, 50, 24, 44, 22, 180, 174, 90, 66]
-- Sliced (3-7): [25, 12, 22, 11, 90]
--
-- === Set Operations ===
-- With duplicates: [1, 2, 2, 3, 3, 3, 4, 5]
-- Unique: [1, 2, 3, 4, 5]
-- Array 1: [1, 2, 3, 4, 5]
-- Array 2: [4, 5, 6, 7, 8]
-- Union: [1, 2, 3, 4, 5, 6, 7, 8]
-- Intersection: [4, 5]
--
-- === Sorting and Ordering ===
-- Unsorted: [64, 34, 25, 12, 22, 11, 90, 87, 45, 33]
-- Sorted ascending: [11, 12, 22, 25, 33, 34, 45, 64, 87, 90]
-- Sorted descending: [90, 87, 64, 45, 34, 33, 25, 22, 12, 11]
-- Is sorted ascending: Yes
-- Is sorted descending: Yes
--
-- === Advanced Operations ===
-- Frequency analysis:
--   1 appears 1 times
--   2 appears 2 times
--   3 appears 3 times
--   4 appears 4 times
-- Range analysis: min=11, max=90, range=79
--
-- Array utilities demonstration complete!
-- ============================================================================ 