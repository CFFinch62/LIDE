-- ============================================================================
-- DATA VALIDATION
-- ============================================================================
-- This program demonstrates comprehensive data validation
-- Shows: Input validation, error handling, data verification
-- ============================================================================

print("=== Data Validation System ===")
print("1. Numeric validation")
print("2. String validation")
print("3. Date validation")
print("4. Email validation")
print("5. Password validation")
print("6. Form validation")
io.write("Enter your choice (1-6): ")
local choice = tonumber(io.read())

-- Numeric Validation Functions
local function isNumeric(str)
    if not str or str == "" then
        return false
    end
    
    local hasDigit = false
    local hasDecimal = false
    
    for i = 1, #str do
        local char = str:sub(i, i)
        
        if char:match("%d") then
            hasDigit = true
        elseif char == "." and not hasDecimal then
            hasDecimal = true
        elseif char == "-" and i == 1 then
            -- Allow negative sign at beginning
        elseif char == "+" and i == 1 then
            -- Allow positive sign at beginning
        else
            return false
        end
    end
    
    return hasDigit
end

local function numericValidation()
    print("")
    print("=== Numeric Validation ===")
    
    io.write("Enter a number: ")
    local input = io.read()
    
    if isNumeric(input) then
        local number = tonumber(input)
        print(string.format("Valid number: %s", number))
        
        -- Additional numeric checks
        if number == math.floor(number) then
            print("Type: Integer")
        else
            print("Type: Real number")
        end
        
        if number > 0 then
            print("Sign: Positive")
        elseif number < 0 then
            print("Sign: Negative")
        else
            print("Sign: Zero")
        end
        
        if number >= 0 and number <= 100 then
            print("Range: Within 0-100")
        else
            print("Range: Outside 0-100")
        end
        
    else
        print("Error: Invalid numeric input!")
    end
    
    -- Range validation example
    print("")
    io.write("Enter a number between 1 and 50: ")
    input = io.read()
    
    if isNumeric(input) then
        local number = tonumber(input)
        if number >= 1 and number <= 50 then
            print(string.format("Valid range: %s", number))
        else
            print("Error: Number must be between 1 and 50!")
        end
    else
        print("Error: Invalid numeric input!")
    end
end

-- String Validation Functions
local function isAlphabetic(str)
    if not str or str == "" then
        return false
    end
    
    for i = 1, #str do
        local char = str:sub(i, i)
        if not char:match("[%a%s]") then
            return false
        end
    end
    return true
end

local function isAlphanumeric(str)
    if not str or str == "" then
        return false
    end
    
    for i = 1, #str do
        local char = str:sub(i, i)
        if not char:match("[%a%d%s]") then
            return false
        end
    end
    return true
end

local function countUppercase(str)
    local count = 0
    for i = 1, #str do
        local char = str:sub(i, i)
        if char:match("%u") then
            count = count + 1
        end
    end
    return count
end

local function countLowercase(str)
    local count = 0
    for i = 1, #str do
        local char = str:sub(i, i)
        if char:match("%l") then
            count = count + 1
        end
    end
    return count
end

local function stringValidation()
    print("")
    print("=== String Validation ===")
    
    io.write("Enter text to validate: ")
    local text = io.read()
    
    print(string.format("Text: '%s'", text))
    print(string.format("Length: %d characters", #text))
    
    -- Basic string checks
    if #text == 0 then
        print("Status: Empty string")
    else
        print("Status: Non-empty string")
    end
    
    if isAlphabetic(text) then
        print("Type: Alphabetic only")
    elseif isAlphanumeric(text) then
        print("Type: Alphanumeric")
    elseif isNumeric(text) then
        print("Type: Numeric")
    else
        print("Type: Mixed characters")
    end
    
    -- Length validation
    if #text < 3 then
        print("Warning: String is too short (minimum 3 characters)")
    elseif #text > 50 then
        print("Warning: String is too long (maximum 50 characters)")
    else
        print("Length: Acceptable")
    end
    
    -- Case analysis
    local upper = countUppercase(text)
    local lower = countLowercase(text)
    
    print(string.format("Uppercase letters: %d", upper))
    print(string.format("Lowercase letters: %d", lower))
    
    if upper == 0 and lower > 0 then
        print("Case: All lowercase")
    elseif lower == 0 and upper > 0 then
        print("Case: All uppercase")
    elseif upper > 0 and lower > 0 then
        print("Case: Mixed case")
    else
        print("Case: No letters")
    end
end

-- Date Validation Functions
local function isLeapYear(year)
    return (year % 4 == 0 and year % 100 ~= 0) or (year % 400 == 0)
end

local function getDaysInMonth(month, year)
    if month == 1 or month == 3 or month == 5 or month == 7 or month == 8 or month == 10 or month == 12 then
        return 31
    elseif month == 4 or month == 6 or month == 9 or month == 11 then
        return 30
    elseif month == 2 then
        if isLeapYear(year) then
            return 29
        else
            return 28
        end
    else
        return 0
    end
end

local function isValidDate(day, month, year)
    -- Basic range checks
    if day < 1 or month < 1 or month > 12 or year < 1900 or year > 2100 then
        return false
    end
    
    -- Get days in month
    local daysInMonth = getDaysInMonth(month, year)
    
    -- Check if day is valid for the month
    return day <= daysInMonth
end

local function getMonthName(month)
    local months = {
        "January", "February", "March", "April", "May", "June",
        "July", "August", "September", "October", "November", "December"
    }
    return months[month] or "Invalid"
end

local function dateValidation()
    print("")
    print("=== Date Validation ===")
    
    io.write("Enter day (1-31): ")
    local day = tonumber(io.read())
    io.write("Enter month (1-12): ")
    local month = tonumber(io.read())
    io.write("Enter year (1900-2100): ")
    local year = tonumber(io.read())
    
    -- Validate date components
    local validDay = day and day >= 1 and day <= 31
    local validMonth = month and month >= 1 and month <= 12
    local validYear = year and year >= 1900 and year <= 2100
    
    if not validDay then
        print("Error: Invalid day!")
    end
    
    if not validMonth then
        print("Error: Invalid month!")
    end
    
    if not validYear then
        print("Error: Invalid year!")
    end
    
    -- Check if date is valid
    if isValidDate(day, month, year) then
        print(string.format("Valid date: %d/%d/%d", day, month, year))
        
        -- Additional date information
        if isLeapYear(year) then
            print("Year: Leap year")
        else
            print("Year: Common year")
        end
        
        print(string.format("Month: %s", getMonthName(month)))
        
    else
        print("Error: Invalid date combination!")
    end
end

-- Email Validation Functions
local function isValidEmail(email)
    -- Check for @ symbol
    local atPosition = email:find("@")
    if not atPosition then
        return false
    end
    
    -- Extract username and domain
    local username = email:sub(1, atPosition - 1)
    local domain = email:sub(atPosition + 1)
    
    -- Basic validation
    if #username < 1 or #domain < 1 then
        return false
    end
    
    -- Check for spaces
    if email:find(" ") then
        return false
    end
    
    -- Check for multiple @ symbols
    local atCount = 0
    for i = 1, #email do
        if email:sub(i, i) == "@" then
            atCount = atCount + 1
        end
    end
    
    if atCount ~= 1 then
        return false
    end
    
    return true
end

local function extractEmailParts(email)
    local atPosition = email:find("@")
    if atPosition then
        local username = email:sub(1, atPosition - 1)
        local domain = email:sub(atPosition + 1)
        return username, domain
    else
        return "", ""
    end
end

local function emailValidation()
    print("")
    print("=== Email Validation ===")
    
    io.write("Enter email address: ")
    local email = io.read()
    
    print(string.format("Email: '%s'", email))
    
    -- Validate email format
    if isValidEmail(email) then
        print("Status: Valid email format")
        
        -- Extract components
        local username, domain = extractEmailParts(email)
        
        print(string.format("Username: %s", username))
        print(string.format("Domain: %s", domain))
        
        -- Additional checks
        if #username < 3 then
            print("Warning: Username is very short")
        end
        
        if #domain < 5 then
            print("Warning: Domain is very short")
        end
        
    else
        print("Status: Invalid email format")
        print("Requirements:")
        print("- Must contain @ symbol")
        print("- Username before @")
        print("- Domain after @")
        print("- No spaces allowed")
    end
end

-- Password Validation Functions
local function hasUppercase(str)
    return countUppercase(str) > 0
end

local function hasLowercase(str)
    return countLowercase(str) > 0
end

local function hasDigit(str)
    for i = 1, #str do
        local char = str:sub(i, i)
        if char:match("%d") then
            return true
        end
    end
    return false
end

local function hasSpecialChar(str)
    local specialChars = "!@#$%^&*()_+-=[]{}|;:,.<>?"
    for i = 1, #str do
        local char = str:sub(i, i)
        if specialChars:find(char, 1, true) then
            return true
        end
    end
    return false
end

local function calculatePasswordStrength(password, feedback)
    local score = 0
    local length = #password
    
    -- Length check
    if length >= 8 then
        score = score + 2
    elseif length >= 6 then
        score = score + 1
    end
    
    -- Character type checks
    if hasUppercase(password) then score = score + 1 end
    if hasLowercase(password) then score = score + 1 end
    if hasDigit(password) then score = score + 1 end
    if hasSpecialChar(password) then score = score + 1 end
    
    -- Complexity bonus
    if hasUppercase(password) and hasLowercase(password) and hasDigit(password) and hasSpecialChar(password) then
        score = score + 2
    end
    
    -- Length bonus
    if length >= 12 then
        score = score + 1
    end
    
    -- Set feedback
    if score >= 8 then
        feedback = "Strong password"
    elseif score >= 6 then
        feedback = "Moderate password"
    elseif score >= 4 then
        feedback = "Weak password"
    else
        feedback = "Very weak password"
    end
    
    return score, feedback
end

local function analyzePassword(password)
    local length = #password
    local upper = countUppercase(password)
    local lower = countLowercase(password)
    local digit = 0
    local special = 0
    
    for i = 1, #password do
        local char = password:sub(i, i)
        if char:match("%d") then
            digit = digit + 1
        elseif char:match("[!@#$%%^&*()_+%-=%[%]{}|;:,.<>?]") then
            special = special + 1
        end
    end
    
    print("")
    print("Password Analysis:")
    print(string.format("Length: %d characters", length))
    print(string.format("Uppercase letters: %d", upper))
    print(string.format("Lowercase letters: %d", lower))
    print(string.format("Digits: %d", digit))
    print(string.format("Special characters: %d", special))
    
    -- Character distribution
    if length > 0 then
        print("Character distribution:")
        print(string.format("  Letters: %.1f%%", ((upper + lower) / length) * 100))
        print(string.format("  Digits: %.1f%%", (digit / length) * 100))
        print(string.format("  Special: %.1f%%", (special / length) * 100))
    end
end

local function passwordValidation()
    print("")
    print("=== Password Validation ===")
    
    io.write("Enter password: ")
    local password = io.read()
    
    print(string.format("Password: '%s'", password))
    
    -- Validate password strength
    local score, feedback = calculatePasswordStrength(password)
    
    print(string.format("Password strength: %d/10", score))
    print(string.format("Feedback: %s", feedback))
    
    -- Detailed analysis
    analyzePassword(password)
    
    -- Recommendations
    if score < 5 then
        print("Recommendations:")
        print("- Use at least 8 characters")
        print("- Include uppercase and lowercase letters")
        print("- Include numbers and special characters")
        print("- Avoid common words")
    end
end

-- Form Validation Functions
local function isValidName(name)
    local length = #name
    local wordCount = 0
    local inWord = false
    
    for i = 1, #name do
        local char = name:sub(i, i)
        if char:match("%s") then
            inWord = false
        elseif not inWord then
            wordCount = wordCount + 1
            inWord = true
        end
    end
    
    -- Basic checks
    if length < 2 or length > 50 then
        return false
    end
    
    if wordCount < 2 then
        return false
    end
    
    -- Check for valid characters
    if not isAlphabetic(name) then
        return false
    end
    
    return true
end

local function isValidPhone(phone)
    local digits = 0
    
    for i = 1, #phone do
        local char = phone:sub(i, i)
        if char:match("%d") then
            digits = digits + 1
        elseif not char:match("[%s%-%(%)]") then
            return false
        end
    end
    
    -- Check for reasonable number of digits
    return digits >= 10 and digits <= 15
end

local function formValidation()
    print("")
    print("=== Form Validation ===")
    
    local valid = true
    
    -- Name validation
    io.write("Enter full name: ")
    local name = io.read()
    if not isValidName(name) then
        print("Error: Invalid name format!")
        valid = false
    end
    
    -- Email validation
    io.write("Enter email: ")
    local email = io.read()
    if not isValidEmail(email) then
        print("Error: Invalid email format!")
        valid = false
    end
    
    -- Phone validation
    io.write("Enter phone number: ")
    local phone = io.read()
    if not isValidPhone(phone) then
        print("Error: Invalid phone format!")
        valid = false
    end
    
    -- Age validation
    io.write("Enter age: ")
    local age = tonumber(io.read())
    if not age or age < 13 or age > 120 then
        print("Error: Age must be between 13 and 120!")
        valid = false
    end
    
    -- Final result
    print("")
    if valid then
        print("Form validation: PASSED")
        print("All fields are valid!")
    else
        print("Form validation: FAILED")
        print("Please correct the errors above.")
    end
end

-- Process choice
if choice == 1 then
    numericValidation()
elseif choice == 2 then
    stringValidation()
elseif choice == 3 then
    dateValidation()
elseif choice == 4 then
    emailValidation()
elseif choice == 5 then
    passwordValidation()
elseif choice == 6 then
    formValidation()
else
    print("Invalid choice! Using numeric validation.")
    numericValidation()
end

print("Data validation demonstration complete!")

-- ============================================================================
-- EXPECTED OUTPUT:
-- === Data Validation System ===
-- 1. Numeric validation
-- 2. String validation
-- 3. Date validation
-- 4. Email validation
-- 5. Password validation
-- 6. Form validation
-- Enter your choice (1-6): 1
--
-- === Numeric Validation ===
-- Enter a number: 42.5
-- Valid number: 42.5
-- Type: Real number
-- Sign: Positive
-- Range: Within 0-100
--
-- Data validation demonstration complete!
-- ============================================================================ 