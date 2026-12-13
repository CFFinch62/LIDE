-- ============================================================================
-- NUMBER PATTERNS
-- ============================================================================
-- This program demonstrates for loops and nested loops
-- Shows: For loops, nested loops, pattern generation
-- ============================================================================

print("=== Number Patterns ===")
io.write("Enter number of rows (1-10): ")
local rows = tonumber(io.read())

if not rows or rows < 1 or rows > 10 then
    print("Invalid input! Using default of 5 rows.")
    rows = 5
end

-- Pattern 1: Right triangle of numbers
print("")
print("Pattern 1: Right Triangle")
for i = 1, rows do
    for j = 1, i do
        io.write(j .. " ")
    end
    print()  -- New line
end

-- Pattern 2: Inverted right triangle
print("")
print("Pattern 2: Inverted Right Triangle")
for i = rows, 1, -1 do
    for j = 1, i do
        io.write(j .. " ")
    end
    print()
end

-- Pattern 3: Number pyramid
print("")
print("Pattern 3: Number Pyramid")
for i = 1, rows do
    -- Print spaces for alignment
    for j = 1, (rows - i) do
        io.write("  ")
    end
    -- Print numbers
    for j = 1, i do
        io.write(j .. " ")
    end
    -- Print numbers in reverse (excluding the last one)
    for j = (i - 1), 1, -1 do
        io.write(j .. " ")
    end
    print()
end

-- Pattern 4: Multiplication table
print("")
print("Pattern 4: Multiplication Table")
io.write("   ")  -- Header spacing
for j = 1, 10 do
    io.write(j .. "  ")
end
print()

for i = 1, 10 do
    io.write(i .. "  ")  -- Row header
    for j = 1, 10 do
        local product = i * j
        if product < 10 then
            io.write(" " .. product .. " ")
        else
            io.write(product .. " ")
        end
    end
    print()
end

-- Pattern 5: Fibonacci triangle
print("")
print("Pattern 5: Fibonacci Triangle")
for i = 1, rows do
    local a, b = 0, 1
    for j = 1, i do
        io.write(b .. " ")
        local c = a + b
        a, b = b, c
    end
    print()
end

print("")
print("Pattern demonstration complete!")

-- ============================================================================
-- EXPECTED OUTPUT:
-- === Number Patterns ===
-- Enter number of rows (1-10): 5
--
-- Pattern 1: Right Triangle
-- 1
-- 1 2
-- 1 2 3
-- 1 2 3 4
-- 1 2 3 4 5
--
-- Pattern 2: Inverted Right Triangle
-- 1 2 3 4 5
-- 1 2 3 4
-- 1 2 3
-- 1 2
-- 1
--
-- Pattern 3: Number Pyramid
--     1
--   1 2 1
-- 1 2 3 2 1
--
-- Pattern 4: Multiplication Table
--    1  2  3  4  5  6  7  8  9 10
-- 1  1  2  3  4  5  6  7  8  9 10
-- 2  2  4  6  8 10 12 14 16 18 20
-- 3  3  6  9 12 15 18 21 24 27 30
-- 4  4  8 12 16 20 24 28 32 36 40
-- 5  5 10 15 20 25 30 35 40 45 50
--
-- Pattern 5: Fibonacci Triangle
-- 1
-- 1 1
-- 1 1 2
-- 1 1 2 3
-- 1 1 2 3 5
--
-- Pattern demonstration complete!
-- ============================================================================ 