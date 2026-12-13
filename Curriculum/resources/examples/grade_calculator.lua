-- ============================================================================
-- GRADE CALCULATOR
-- ============================================================================
-- This program demonstrates if-else statements and nested conditions
-- Shows: IF-THEN-ELSE, nested conditions, input validation, string operations
-- ============================================================================

print("=== Grade Calculator ===")
print("Enter student scores (enter -1 to finish):")
print("")

-- Initialize variables
local totalStudents = 0
local totalScore = 0

-- Function to determine letter grade
local function getLetterGrade(score)
    if score >= 90 then
        return "A"
    elseif score >= 80 then
        return "B"
    elseif score >= 70 then
        return "C"
    elseif score >= 60 then
        return "D"
    else
        return "F"
    end
end

-- Function to add plus/minus to grade
local function addPlusMinus(letterGrade, score)
    if letterGrade == "F" then
        return letterGrade
    end
    
    local remainder = score % 10
    if remainder >= 7 then
        return letterGrade .. "+"
    elseif remainder <= 2 then
        return letterGrade .. "-"
    else
        return letterGrade
    end
end

-- Main input loop
while true do
    io.write(string.format("Enter score for student %d (0-100): ", totalStudents + 1))
    local score = tonumber(io.read())
    
    if score == -1 then
        break
    end
    
    -- Validate score
    if not score or score < 0 or score > 100 then
        print("Invalid score! Please enter a value between 0 and 100.")
    else
        totalStudents = totalStudents + 1
        totalScore = totalScore + score
        
        -- Determine letter grade
        local letterGrade = getLetterGrade(score)
        letterGrade = addPlusMinus(letterGrade, score)
        
        print(string.format("Student %d: %.1f%% = %s", totalStudents, score, letterGrade))
    end
end

-- Calculate and display class statistics
if totalStudents > 0 then
    local classAverage = totalScore / totalStudents
    
    print("")
    print("=== Class Summary ===")
    print(string.format("Total students: %d", totalStudents))
    print(string.format("Class average: %.2f%%", classAverage))
    
    -- Determine class performance level
    if classAverage >= 90 then
        print("Class performance: Excellent")
    elseif classAverage >= 80 then
        print("Class performance: Good")
    elseif classAverage >= 70 then
        print("Class performance: Satisfactory")
    elseif classAverage >= 60 then
        print("Class performance: Needs Improvement")
    else
        print("Class performance: Poor")
    end
else
    print("No valid scores entered.")
end

print("Thank you for using Grade Calculator!")

-- ============================================================================
-- EXPECTED OUTPUT:
-- === Grade Calculator ===
-- Enter student scores (enter -1 to finish):
--
-- Enter score for student 1 (0-100): 95
-- Student 1: 95.0% = A
-- Enter score for student 2 (0-100): 87
-- Student 2: 87.0% = B+
-- Enter score for student 3 (0-100): 72
-- Student 3: 72.0% = C-
-- Enter score for student 4 (0-100): 55
-- Student 4: 55.0% = F
-- Enter score for student 5 (0-100): -1
--
-- === Class Summary ===
-- Total students: 4
-- Class average: 77.25%
-- Class performance: Satisfactory
-- Thank you for using Grade Calculator!
-- ============================================================================ 