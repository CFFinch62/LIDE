-- ============================================================================
-- DATA PROCESSING
-- ============================================================================
-- This program demonstrates while loops and data validation
-- Shows: While loops, data validation, statistical calculations
-- ============================================================================

print("=== Data Processing ===")
print("Enter numbers (enter -999 to finish):")
print("")

-- Initialize variables
local numbers = {}
local count = 0
local sum = 0

-- Collect data
while count < 100 do
    io.write(string.format("Enter number %d: ", count + 1))
    local input = tonumber(io.read())
    
    if input == -999 then
        break
    end
    
    -- Validate input (basic validation)
    if not input or input < -1000 or input > 1000 then
        print("Number out of range (-1000 to 1000). Skipping...")
    else
        count = count + 1
        numbers[count] = input
        sum = sum + input
    end
end

-- Process and display results
if count > 0 then
    local average = sum / count
    local min = numbers[1]
    local max = numbers[1]
    
    -- Find min and max
    for i = 2, count do
        if numbers[i] < min then
            min = numbers[i]
        end
        if numbers[i] > max then
            max = numbers[i]
        end
    end
    
    -- Display statistics
    print("")
    print("=== Data Analysis ===")
    print(string.format("Total numbers entered: %d", count))
    print(string.format("Sum: %.2f", sum))
    print(string.format("Average: %.2f", average))
    print(string.format("Minimum: %.2f", min))
    print(string.format("Maximum: %.2f", max))
    print(string.format("Range: %.2f", max - min))
    
    -- Display all numbers
    print("")
    print("All numbers entered:")
    for i = 1, count do
        io.write(string.format("%.1f ", numbers[i]))
        if i % 10 == 0 then
            print()  -- New line every 10 numbers
        end
    end
    print()
    
    -- Count positive, negative, and zero
    local positive = 0
    local negative = 0
    local zero = 0
    
    for i = 1, count do
        if numbers[i] > 0 then
            positive = positive + 1
        elseif numbers[i] < 0 then
            negative = negative + 1
        else
            zero = zero + 1
        end
    end
    
    print("")
    print("Number breakdown:")
    print(string.format("Positive numbers: %d", positive))
    print(string.format("Negative numbers: %d", negative))
    print(string.format("Zero values: %d", zero))
    
    -- Calculate standard deviation
    local variance = 0
    for i = 1, count do
        variance = variance + (numbers[i] - average) ^ 2
    end
    variance = variance / count
    local stdDev = math.sqrt(variance)
    
    print(string.format("Standard deviation: %.2f", stdDev))
    
else
    print("No valid numbers entered.")
end

print("")
print("Data processing complete!")

-- ============================================================================
-- EXPECTED OUTPUT:
-- === Data Processing ===
-- Enter numbers (enter -999 to finish):
--
-- Enter number 1: 10
-- Enter number 2: 25
-- Enter number 3: -5
-- Enter number 4: 0
-- Enter number 5: 42
-- Enter number 6: -999
--
-- === Data Analysis ===
-- Total numbers entered: 5
-- Sum: 72.00
-- Average: 14.40
-- Minimum: -5.00
-- Maximum: 42.00
-- Range: 47.00
--
-- All numbers entered:
-- 10.0 25.0 -5.0 0.0 42.0
--
-- Number breakdown:
-- Positive numbers: 3
-- Negative numbers: 1
-- Zero values: 1
-- Standard deviation: 18.50
--
-- Data processing complete!
-- ============================================================================ 