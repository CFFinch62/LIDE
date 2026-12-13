-- ============================================================================
-- FIBONACCI SEQUENCE
-- ============================================================================
-- This program demonstrates mathematical sequences and loops
-- Shows: Mathematical sequences, for loops, table operations
-- ============================================================================

print("=== Fibonacci Sequence Generator ===")
print("1. Generate sequence to n terms")
print("2. Generate sequence up to limit")
print("3. Find specific Fibonacci number")
print("4. Analyze sequence properties")
io.write("Enter your choice (1-4): ")
local choice = tonumber(io.read())

-- Function to generate Fibonacci sequence to n terms
local function generateToNTerms()
    print("")
    io.write("Enter number of terms (1-50): ")
    local n = tonumber(io.read())
    
    if not n or n < 1 or n > 50 then
        print("Invalid input! Using 20 terms.")
        n = 20
    end
    
    local fib = {}
    
    -- Generate sequence
    fib[1] = 0
    if n > 1 then
        fib[2] = 1
    end
    
    for i = 3, n do
        fib[i] = fib[i - 1] + fib[i - 2]
    end
    
    -- Display sequence
    print(string.format("Fibonacci sequence (first %d terms):", n))
    for i = 1, n do
        io.write(fib[i] .. " ")
        if i % 10 == 0 then
            print()  -- New line every 10 numbers
        end
    end
    print()
end

-- Function to generate Fibonacci sequence up to a limit
local function generateToLimit()
    print("")
    io.write("Enter upper limit: ")
    local limit = tonumber(io.read())
    
    if not limit or limit < 0 then
        print("Invalid limit! Using 1000.")
        limit = 1000
    end
    
    local fib = {}
    local count = 0
    
    -- Generate sequence up to limit
    fib[1] = 0
    fib[2] = 1
    count = 2
    
    local i = 3
    while fib[i - 1] + fib[i - 2] <= limit do
        fib[i] = fib[i - 1] + fib[i - 2]
        count = count + 1
        i = i + 1
    end
    
    -- Display sequence
    print(string.format("Fibonacci sequence up to %d:", limit))
    for i = 1, count do
        io.write(fib[i] .. " ")
        if i % 10 == 0 then
            print()
        end
    end
    print()
    print(string.format("Total terms: %d", count))
end

-- Function to find the nth Fibonacci number
local function findSpecificNumber()
    print("")
    io.write("Enter position (1-40): ")
    local n = tonumber(io.read())
    
    if not n or n < 1 or n > 40 then
        print("Invalid position! Using 20.")
        n = 20
    end
    
    local function fibonacciNumber(pos)
        if pos == 1 then
            return 0
        elseif pos == 2 then
            return 1
        else
            local a, b = 0, 1
            for i = 3, pos do
                local c = a + b
                a, b = b, c
            end
            return b
        end
    end
    
    local result = fibonacciNumber(n)
    print(string.format("Fibonacci number at position %d is: %d", n, result))
end

-- Function to analyze sequence properties
local function analyzeSequence()
    print("")
    print("=== Fibonacci Sequence Analysis (first 30 terms) ===")
    
    local fib = {}
    
    -- Generate first 30 Fibonacci numbers
    fib[1] = 0
    fib[2] = 1
    
    for i = 3, 30 do
        fib[i] = fib[i - 1] + fib[i - 2]
    end
    
    -- Analyze properties
    local evenCount = 0
    local oddCount = 0
    local sum = 0
    
    print("Sequence:")
    for i = 1, 30 do
        io.write(fib[i] .. " ")
        if i % 10 == 0 then
            print()
        end
        
        sum = sum + fib[i]
        if fib[i] % 2 == 0 then
            evenCount = evenCount + 1
        else
            oddCount = oddCount + 1
        end
    end
    print()
    
    print("Analysis:")
    print("Total terms: 30")
    print(string.format("Sum of all terms: %d", sum))
    print(string.format("Even numbers: %d", evenCount))
    print(string.format("Odd numbers: %d", oddCount))
    print(string.format("Average: %.2f", sum / 30))
    
    -- Find largest and smallest
    local min = fib[1]
    local max = fib[1]
    
    for i = 2, 30 do
        if fib[i] < min then
            min = fib[i]
        end
        if fib[i] > max then
            max = fib[i]
        end
    end
    
    print(string.format("Smallest: %d", min))
    print(string.format("Largest: %d", max))
    print(string.format("Range: %d", max - min))
    
    -- Check for perfect squares
    local function isPerfectSquare(num)
        if num < 0 then
            return false
        end
        
        local root = 0
        while root * root <= num do
            if root * root == num then
                return true
            end
            root = root + 1
        end
        return false
    end
    
    local perfectSquares = 0
    io.write("Perfect squares in sequence: ")
    for i = 1, 30 do
        if isPerfectSquare(fib[i]) then
            io.write(fib[i] .. " ")
            perfectSquares = perfectSquares + 1
        end
    end
    if perfectSquares == 0 then
        io.write("None found")
    end
    print()
end

-- Process choice
if choice == 1 then
    generateToNTerms()
elseif choice == 2 then
    generateToLimit()
elseif choice == 3 then
    findSpecificNumber()
elseif choice == 4 then
    analyzeSequence()
else
    print("Invalid choice! Using option 1.")
    generateToNTerms()
end

print("Fibonacci analysis complete!")

-- ============================================================================
-- EXPECTED OUTPUT:
-- === Fibonacci Sequence Generator ===
-- 1. Generate sequence to n terms
-- 2. Generate sequence up to limit
-- 3. Find specific Fibonacci number
-- 4. Analyze sequence properties
-- Enter your choice (1-4): 1
--
-- Enter number of terms (1-50): 15
-- Fibonacci sequence (first 15 terms):
-- 0 1 1 2 3 5 8 13 21 34
-- 55 89 144 233 377
--
-- Fibonacci analysis complete!
-- ============================================================================ 