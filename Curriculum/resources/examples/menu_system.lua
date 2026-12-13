-- ============================================================================
-- MENU SYSTEM
-- ============================================================================
-- This program demonstrates control structures and program flow
-- Shows: IF-THEN-ELSE, functions, user interface design
-- ============================================================================

print("=== Menu System ===")
print("")

-- Function to get and display personal information
local function personalInfo()
    print("")
    print("=== Personal Information ===")
    io.write("Enter your name: ")
    local name = io.read()
    io.write("Enter your age: ")
    local age = tonumber(io.read())
    
    if not age or age < 0 then
        print("Invalid age entered!")
    else
        print(string.format("Hello %s!", name))
        print(string.format("You are %d years old.", age))
        
        if age < 18 then
            print("You are a minor.")
        elseif age < 65 then
            print("You are an adult.")
        else
            print("You are a senior citizen.")
        end
    end
end

-- Function to convert temperatures
local function temperatureConverter()
    print("")
    print("=== Temperature Converter ===")
    io.write("Enter temperature: ")
    local temp = tonumber(io.read())
    io.write("Enter unit (C for Celsius, F for Fahrenheit): ")
    local unit = io.read()
    
    if unit:upper() == "C" then
        local converted = (temp * 9 / 5) + 32
        print(string.format("%.1f°C = %.2f°F", temp, converted))
    elseif unit:upper() == "F" then
        local converted = (temp - 32) * 5 / 9
        print(string.format("%.1f°F = %.2f°C", temp, converted))
    else
        print("Invalid unit! Use C or F.")
    end
end

-- Function for simple math quiz
local function mathQuiz()
    print("")
    print("=== Math Quiz ===")
    
    math.randomseed(os.time())
    local num1 = math.random(1, 10)
    local num2 = math.random(1, 10)
    local answer = num1 + num2
    
    io.write(string.format("What is %d + %d? ", num1, num2))
    local userAnswer = tonumber(io.read())
    
    if userAnswer == answer then
        print("Correct! Well done!")
    else
        print(string.format("Incorrect. The answer is %d", answer))
    end
end

-- Function to display help
local function displayHelp()
    print("")
    print("=== Help ===")
    print("This menu system demonstrates:")
    print("- Control structures for menu selection")
    print("- Function calls for modular code")
    print("- Input validation and error handling")
    print("- User interface design")
    print("")
    print("Each menu option performs a different function:")
    print("1. Collects and displays personal information")
    print("2. Converts temperatures between units")
    print("3. Presents a simple math quiz")
    print("4. Shows this help information")
    print("5. Exits the program")
end

-- Main menu loop
local continue = true

while continue do
    -- Display main menu
    print("")
    print("=== Main Menu ===")
    print("1. Personal Information")
    print("2. Temperature Converter")
    print("3. Simple Math Quiz")
    print("4. Display Help")
    print("5. Exit")
    io.write("Enter your choice (1-5): ")
    local choice = tonumber(io.read())
    
    -- Process menu choice
    if choice == 1 then
        personalInfo()
    elseif choice == 2 then
        temperatureConverter()
    elseif choice == 3 then
        mathQuiz()
    elseif choice == 4 then
        displayHelp()
    elseif choice == 5 then
        continue = false
    else
        print("Invalid choice! Please enter 1-5.")
    end
end

print("Thank you for using the Menu System!")

-- ============================================================================
-- EXPECTED OUTPUT:
-- === Menu System ===
--
-- === Main Menu ===
-- 1. Personal Information
-- 2. Temperature Converter
-- 3. Simple Math Quiz
-- 4. Display Help
-- 5. Exit
-- Enter your choice (1-5): 1
--
-- === Personal Information ===
-- Enter your name: John
-- Enter your age: 25
-- Hello John!
-- You are 25 years old.
-- You are an adult.
--
-- === Main Menu ===
-- 1. Personal Information
-- 2. Temperature Converter
-- 3. Simple Math Quiz
-- 4. Display Help
-- 5. Exit
-- Enter your choice (1-5): 5
-- Thank you for using the Menu System!
-- ============================================================================ 