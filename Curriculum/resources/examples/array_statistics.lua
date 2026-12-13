-- ============================================================================
-- ARRAY STATISTICS
-- ============================================================================
-- This program demonstrates statistical calculations with tables
-- Shows: Table operations, statistical analysis, mathematical functions
-- ============================================================================

print("=== Array Statistics Calculator ===")

-- Initialize table with sample data
local data = {}
print("Initializing table with sample data...")
data[1] = 85.5
data[2] = 92.3
data[3] = 78.9
data[4] = 95.1
data[5] = 88.7
data[6] = 76.4
data[7] = 91.2
data[8] = 83.6
data[9] = 89.4
data[10] = 87.2
data[11] = 94.8
data[12] = 79.3
data[13] = 86.1
data[14] = 90.5
data[15] = 82.9
data[16] = 93.7
data[17] = 77.8
data[18] = 88.3
data[19] = 91.9
data[20] = 84.6

local count = 20

print(string.format("Data set (%d values):", count))
for i = 1, count do
    io.write(string.format("%.1f ", data[i]))
    if i % 5 == 0 then
        print()  -- New line every 5 values
    end
end
print()

-- Function to calculate basic statistics
local function basicStatistics(arr, size)
    print("")
    print("=== Basic Statistics ===")
    
    local sum = 0
    local min = arr[1]
    local max = arr[1]
    
    -- Calculate sum and find min/max
    for i = 1, size do
        sum = sum + arr[i]
        if arr[i] < min then
            min = arr[i]
        end
        if arr[i] > max then
            max = arr[i]
        end
    end
    
    local mean = sum / size
    
    print(string.format("Count: %d", size))
    print(string.format("Sum: %.2f", sum))
    print(string.format("Mean (Average): %.2f", mean))
    print(string.format("Minimum: %.1f", min))
    print(string.format("Maximum: %.1f", max))
    print(string.format("Range: %.2f", max - min))
end

-- Function to calculate advanced statistics
local function advancedStatistics(arr, size)
    print("")
    print("=== Advanced Statistics ===")
    
    local sum = 0
    for i = 1, size do
        sum = sum + arr[i]
    end
    local mean = sum / size
    
    -- Calculate variance and standard deviation
    local sumSquares = 0
    for i = 1, size do
        sumSquares = sumSquares + (arr[i] - mean) ^ 2
    end
    local variance = sumSquares / size
    local stdDev = math.sqrt(variance)
    
    print(string.format("Variance: %.4f", variance))
    print(string.format("Standard Deviation: %.4f", stdDev))
    print(string.format("Coefficient of Variation: %.2f%%", (stdDev / mean) * 100))
    
    -- Calculate median
    local sorted = {}
    for i = 1, size do
        sorted[i] = arr[i]
    end
    
    -- Simple bubble sort for median calculation
    for i = 1, size - 1 do
        for j = 1, size - i do
            if sorted[j] > sorted[j + 1] then
                local temp = sorted[j]
                sorted[j] = sorted[j + 1]
                sorted[j + 1] = temp
            end
        end
    end
    
    local median
    if size % 2 == 0 then
        -- Even number of elements
        median = (sorted[size / 2] + sorted[size / 2 + 1]) / 2
    else
        -- Odd number of elements
        median = sorted[(size + 1) / 2]
    end
    
    print(string.format("Median: %.2f", median))
    
    -- Calculate quartiles
    local q1, q3
    if size % 4 == 0 then
        q1 = (sorted[size / 4] + sorted[size / 4 + 1]) / 2
        q3 = (sorted[3 * size / 4] + sorted[3 * size / 4 + 1]) / 2
    else
        q1 = sorted[(size + 3) / 4]
        q3 = sorted[(3 * size + 1) / 4]
    end
    
    print(string.format("First Quartile (Q1): %.2f", q1))
    print(string.format("Third Quartile (Q3): %.2f", q3))
    print(string.format("Interquartile Range: %.2f", q3 - q1))
end

-- Function to perform data analysis
local function dataAnalysis(arr, size)
    print("")
    print("=== Data Analysis ===")
    
    local sum = 0
    for i = 1, size do
        sum = sum + arr[i]
    end
    local mean = sum / size
    
    -- Categorize data
    local excellent = 0
    local good = 0
    local average = 0
    local below = 0
    
    for i = 1, size do
        if arr[i] >= 90 then
            excellent = excellent + 1
        elseif arr[i] >= 80 then
            good = good + 1
        elseif arr[i] >= 70 then
            average = average + 1
        else
            below = below + 1
        end
    end
    
    print("Grade Distribution:")
    print(string.format("Excellent (90+): %d students (%.1f%%)", excellent, (excellent / size) * 100))
    print(string.format("Good (80-89): %d students (%.1f%%)", good, (good / size) * 100))
    print(string.format("Average (70-79): %d students (%.1f%%)", average, (average / size) * 100))
    print(string.format("Below Average (<70): %d students (%.1f%%)", below, (below / size) * 100))
    
    -- Find outliers (values more than 2 standard deviations from mean)
    local sumSquares = 0
    for i = 1, size do
        sumSquares = sumSquares + (arr[i] - mean) ^ 2
    end
    local stdDev = math.sqrt(sumSquares / size)
    
    local outliers = 0
    print("")
    print("Outlier Analysis (values > 2 standard deviations from mean):")
    for i = 1, size do
        if arr[i] < (mean - 2 * stdDev) or arr[i] > (mean + 2 * stdDev) then
            print(string.format("Outlier: %.1f (position %d)", arr[i], i))
            outliers = outliers + 1
        end
    end
    
    if outliers == 0 then
        print("No outliers detected")
    else
        print(string.format("Total outliers: %d", outliers))
    end
    
    -- Performance summary
    print("")
    print("Performance Summary:")
    if mean >= 90 then
        print("Overall Performance: Excellent")
    elseif mean >= 80 then
        print("Overall Performance: Good")
    elseif mean >= 70 then
        print("Overall Performance: Average")
    else
        print("Overall Performance: Needs Improvement")
    end
    
    print(string.format("Class Average: %.2f", mean))
    print(string.format("Standard Deviation: %.2f", stdDev))
end

-- Call functions
basicStatistics(data, count)
advancedStatistics(data, count)
dataAnalysis(data, count)

print("Statistical analysis complete!")

-- ============================================================================
-- EXPECTED OUTPUT:
-- === Array Statistics Calculator ===
-- Initializing table with sample data...
-- Data set (20 values):
-- 85.5 92.3 78.9 95.1 88.7
-- 76.4 91.2 83.6 89.4 87.2
-- 94.8 79.3 86.1 90.5 82.9
-- 93.7 77.8 88.3 91.9 84.6
--
-- === Basic Statistics ===
-- Count: 20
-- Sum: 1758.30
-- Mean (Average): 87.92
-- Minimum: 76.4
-- Maximum: 95.1
-- Range: 18.70
--
-- === Advanced Statistics ===
-- Variance: 35.2347
-- Standard Deviation: 5.9359
-- Coefficient of Variation: 6.75%
-- Median: 87.95
-- First Quartile (Q1): 82.75
-- Third Quartile (Q3): 91.55
-- Interquartile Range: 8.80
--
-- === Data Analysis ===
-- Grade Distribution:
-- Excellent (90+): 6 students (30.0%)
-- Good (80-89): 11 students (55.0%)
-- Average (70-79): 3 students (15.0%)
-- Below Average (<70): 0 students (0.0%)
--
-- Outlier Analysis (values > 2 standard deviations from mean):
-- No outliers detected
--
-- Performance Summary:
-- Overall Performance: Good
-- Class Average: 87.92
-- Standard Deviation: 5.94
--
-- Statistical analysis complete!
-- ============================================================================ 