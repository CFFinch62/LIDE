-- ============================================================================
-- MULTIPLICATION TABLE
-- ============================================================================
-- This program demonstrates nested loops and table formatting
-- Shows: For loops, nested loops, table formatting, user input
-- ============================================================================

print("=== Multiplication Table Generator ===")
print("1. Standard 10x10 table")
print("2. Custom size table")
print("3. Specific number table")
print("4. Range of tables")
io.write("Enter your choice (1-4): ")
local choice = tonumber(io.read())

-- Function to generate standard 10x10 table
local function standardTable()
    print("")
    print("=== Standard 10x10 Multiplication Table ===")
    
    -- Print header row
    io.write("   ")  -- Spacing for alignment
    for j = 1, 10 do
        if j < 10 then
            io.write(" " .. j .. " ")
        else
            io.write(j .. " ")
        end
    end
    print()
    
    -- Print separator line
    io.write("   ")
    for j = 1, 10 do
        io.write("---")
    end
    print()
    
    -- Print table body
    for i = 1, 10 do
        -- Print row header
        if i < 10 then
            io.write(" " .. i .. " |")
        else
            io.write(i .. " |")
        end
        
        -- Print multiplication results
        for j = 1, 10 do
            local product = i * j
            if product < 10 then
                io.write(" " .. product .. " ")
            elseif product < 100 then
                io.write(" " .. product)
            else
                io.write(product)
            end
        end
        print()
    end
end

-- Function to generate custom size table
local function customTable()
    print("")
    io.write("Enter table size (1-15): ")
    local size = tonumber(io.read())
    
    if not size or size < 1 or size > 15 then
        print("Invalid size! Using size 10.")
        size = 10
    end
    
    print(string.format("=== %dx%d Multiplication Table ===", size, size))
    
    -- Print header row
    io.write("   ")
    for j = 1, size do
        if j < 10 then
            io.write(" " .. j .. " ")
        else
            io.write(j .. " ")
        end
    end
    print()
    
    -- Print separator line
    io.write("   ")
    for j = 1, size do
        io.write("---")
    end
    print()
    
    -- Print table body
    for i = 1, size do
        -- Print row header
        if i < 10 then
            io.write(" " .. i .. " |")
        else
            io.write(i .. " |")
        end
        
        -- Print multiplication results
        for j = 1, size do
            local product = i * j
            if product < 10 then
                io.write(" " .. product .. " ")
            elseif product < 100 then
                io.write(" " .. product)
            else
                io.write(product)
            end
        end
        print()
    end
end

-- Function to generate specific number table
local function specificTable()
    print("")
    io.write("Enter a number for its multiplication table (1-20): ")
    local number = tonumber(io.read())
    
    if not number or number < 1 or number > 20 then
        print("Invalid number! Using 7.")
        number = 7
    end
    
    print(string.format("=== Multiplication Table for %d ===", number))
    
    for i = 1, 12 do
        print(string.format("%d x %d = %d", number, i, number * i))
    end
end

-- Function to generate range of tables
local function rangeTable()
    print("")
    io.write("Enter start number (1-10): ")
    local startNum = tonumber(io.read())
    io.write(string.format("Enter end number (%d-15): ", startNum or 1))
    local endNum = tonumber(io.read())
    
    if not startNum or startNum < 1 or startNum > 10 then
        startNum = 1
    end
    if not endNum or endNum < startNum or endNum > 15 then
        endNum = startNum + 4
    end
    
    print(string.format("=== Multiplication Tables %d to %d ===", startNum, endNum))
    
    for i = startNum, endNum do
        print("")
        print(string.format("Table for %d:", i))
        for j = 1, 12 do
            print(string.format("  %d x %d = %d", i, j, i * j))
        end
    end
end

-- Process choice
if choice == 1 then
    standardTable()
elseif choice == 2 then
    customTable()
elseif choice == 3 then
    specificTable()
elseif choice == 4 then
    rangeTable()
else
    print("Invalid choice! Using standard table.")
    standardTable()
end

print("Table generation complete!")

-- ============================================================================
-- EXPECTED OUTPUT:
-- === Multiplication Table Generator ===
-- 1. Standard 10x10 table
-- 2. Custom size table
-- 3. Specific number table
-- 4. Range of tables
-- Enter your choice (1-4): 1
--
-- === Standard 10x10 Multiplication Table ===
--    1  2  3  4  5  6  7  8  9 10
--   --- --- --- --- --- --- --- --- --- ---
-- 1 | 1  2  3  4  5  6  7  8  9 10
-- 2 | 2  4  6  8 10 12 14 16 18 20
-- 3 | 3  6  9 12 15 18 21 24 27 30
-- 4 | 4  8 12 16 20 24 28 32 36 40
-- 5 | 5 10 15 20 25 30 35 40 45 50
-- 6 | 6 12 18 24 30 36 42 48 54 60
-- 7 | 7 14 21 28 35 42 49 56 63 70
-- 8 | 8 16 24 32 40 48 56 64 72 80
-- 9 | 9 18 27 36 45 54 63 72 81 90
--10 |10 20 30 40 50 60 70 80 90 100
--
-- Table generation complete!
-- ============================================================================ 