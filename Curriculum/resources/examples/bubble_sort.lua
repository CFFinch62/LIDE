-- ============================================================================
-- BUBBLE SORT
-- ============================================================================
-- This program demonstrates bubble sort algorithm
-- Shows: Sorting algorithms, table manipulation, algorithm analysis
-- ============================================================================

print("=== Bubble Sort Algorithm ===")

-- Initialize table with random numbers
local numbers = {}
print("Initializing table with random numbers...")
math.randomseed(os.time())
for i = 1, 10 do
    numbers[i] = math.random(1, 100)
end

print("Original table:")
for i = 1, 10 do
    io.write(numbers[i] .. " ")
end
print()

-- Bubble sort algorithm
local passCount = 0
for i = 1, 9 do
    local swapped = false
    passCount = passCount + 1
    
    print(string.format("Pass %d:", passCount))
    
    for j = 1, (10 - i) do
        if numbers[j] > numbers[j + 1] then
            -- Swap elements
            local temp = numbers[j]
            numbers[j] = numbers[j + 1]
            numbers[j + 1] = temp
            swapped = true
        end
    end
    
    -- Display table after this pass
    for j = 1, 10 do
        io.write(numbers[j] .. " ")
    end
    print()
    
    -- If no swaps occurred, table is sorted
    if not swapped then
        print("Table is sorted! No more passes needed.")
        break
    end
end

print("")
print("Final sorted table:")
for i = 1, 10 do
    io.write(numbers[i] .. " ")
end
print()

-- Demonstrate reverse sorting
print("")
print("=== Reverse Bubble Sort ===")

-- Reinitialize table
for i = 1, 10 do
    numbers[i] = math.random(1, 100)
end

print("Original table:")
for i = 1, 10 do
    io.write(numbers[i] .. " ")
end
print()

-- Reverse bubble sort (descending order)
passCount = 0
for i = 1, 9 do
    local swapped = false
    passCount = passCount + 1
    
    for j = 1, (10 - i) do
        if numbers[j] < numbers[j + 1] then
            -- Swap elements
            local temp = numbers[j]
            numbers[j] = numbers[j + 1]
            numbers[j + 1] = temp
            swapped = true
        end
    end
    
    -- Display table after this pass
    io.write(string.format("Pass %d: ", passCount))
    for j = 1, 10 do
        io.write(numbers[j] .. " ")
    end
    print()
    
    if not swapped then
        print("Table is sorted in descending order!")
        break
    end
end

print("")
print("Final reverse sorted table:")
for i = 1, 10 do
    io.write(numbers[i] .. " ")
end
print()

-- Demonstrate optimized bubble sort
print("")
print("=== Optimized Bubble Sort ===")

-- Reinitialize table
for i = 1, 10 do
    numbers[i] = math.random(1, 100)
end

print("Original table:")
for i = 1, 10 do
    io.write(numbers[i] .. " ")
end
print()

-- Optimized bubble sort with early termination
passCount = 0
local i = 1
while i <= 9 do
    local swapped = false
    passCount = passCount + 1
    
    for j = 1, (10 - i) do
        if numbers[j] > numbers[j + 1] then
            local temp = numbers[j]
            numbers[j] = numbers[j + 1]
            numbers[j + 1] = temp
            swapped = true
        end
    end
    
    io.write(string.format("Pass %d: ", passCount))
    for j = 1, 10 do
        io.write(numbers[j] .. " ")
    end
    print()
    
    if not swapped then
        print("Early termination - table is sorted!")
        break
    end
    
    i = i + 1
end

print("")
print("Final optimized sorted table:")
for i = 1, 10 do
    io.write(numbers[i] .. " ")
end
print()

-- Algorithm analysis
print("")
print("=== Algorithm Analysis ===")
print("Bubble Sort Characteristics:")
print("- Time Complexity: O(n²) in worst and average cases")
print("- Time Complexity: O(n) in best case (already sorted)")
print("- Space Complexity: O(1) - in-place sorting")
print("- Stable: Yes (maintains relative order of equal elements)")
print("- Adaptive: Yes (performs better on partially sorted tables)")

print("")
print("Bubble sort demonstration complete!")

-- ============================================================================
-- EXPECTED OUTPUT:
-- === Bubble Sort Algorithm ===
-- Initializing table with random numbers...
-- Original table:
-- 64 34 25 12 22 11 90 87 45 33
--
-- Pass 1:
-- 34 25 12 22 11 64 87 45 33 90
-- Pass 2:
-- 25 12 22 11 34 64 45 33 87 90
-- Pass 3:
-- 12 22 11 25 34 45 33 64 87 90
-- Pass 4:
-- 12 11 22 25 34 33 45 64 87 90
-- Pass 5:
-- 11 12 22 25 33 34 45 64 87 90
-- Pass 6:
-- 11 12 22 25 33 34 45 64 87 90
-- Table is sorted! No more passes needed.
--
-- Final sorted table:
-- 11 12 22 25 33 34 45 64 87 90
--
-- === Reverse Bubble Sort ===
-- Original table:
-- 78 45 92 13 67 29 81 54 36 19
--
-- Pass 1: 78 92 45 67 29 81 54 36 19 13
-- Pass 2: 92 78 67 45 81 54 36 29 19 13
-- Pass 3: 92 78 67 81 54 45 36 29 19 13
-- Pass 4: 92 78 81 67 54 45 36 29 19 13
-- Pass 5: 92 81 78 67 54 45 36 29 19 13
-- Pass 6: 92 81 78 67 54 45 36 29 19 13
-- Table is sorted in descending order!
--
-- Final reverse sorted table:
-- 92 81 78 67 54 45 36 29 19 13
--
-- === Optimized Bubble Sort ===
-- Original table:
-- 42 18 95 73 31 56 89 24 67 48
--
-- Pass 1: 18 42 73 31 56 89 24 67 48 95
-- Pass 2: 18 42 31 56 73 24 67 48 89 95
-- Pass 3: 18 31 42 56 24 67 48 73 89 95
-- Pass 4: 18 31 42 24 56 48 67 73 89 95
-- Pass 5: 18 31 24 42 48 56 67 73 89 95
-- Pass 6: 18 24 31 42 48 56 67 73 89 95
-- Pass 7: 18 24 31 42 48 56 67 73 89 95
-- Early termination - table is sorted!
--
-- Final optimized sorted table:
-- 18 24 31 42 48 56 67 73 89 95
--
-- === Algorithm Analysis ===
-- Bubble Sort Characteristics:
-- - Time Complexity: O(n²) in worst and average cases
-- - Time Complexity: O(n) in best case (already sorted)
-- - Space Complexity: O(1) - in-place sorting
-- - Stable: Yes (maintains relative order of equal elements)
-- - Adaptive: Yes (performs better on partially sorted tables)
--
-- Bubble sort demonstration complete!
-- ============================================================================ 