-- ============================================================================
-- MODULAR CALCULATOR
-- ============================================================================
-- This program demonstrates modular program design
-- Shows: Function organization, modular programming, user interface
-- ============================================================================

print("=== Modular Calculator ===")
print("")

-- Math Operations Module
local MathOps = {}

function MathOps.add(a, b)
    return a + b
end

function MathOps.subtract(a, b)
    return a - b
end

function MathOps.multiply(a, b)
    return a * b
end

function MathOps.divide(a, b)
    if b == 0 then
        return nil, "Division by zero"
    end
    return a / b
end

function MathOps.power(a, b)
    return a ^ b
end

function MathOps.modulo(a, b)
    if b == 0 then
        return nil, "Modulo by zero"
    end
    return a % b
end

function MathOps.sqrt(a)
    if a < 0 then
        return nil, "Cannot take square root of negative number"
    end
    return math.sqrt(a)
end

function MathOps.factorial(n)
    if n < 0 then
        return nil, "Cannot calculate factorial of negative number"
    elseif n == 0 or n == 1 then
        return 1
    else
        local result = 1
        for i = 2, n do
            result = result * i
        end
        return result
    end
end

-- Validation Module
local Validation = {}

function Validation.isNumber(value)
    return type(value) == "number"
end

function Validation.isInteger(value)
    return type(value) == "number" and value == math.floor(value)
end

function Validation.isPositive(value)
    return type(value) == "number" and value > 0
end

function Validation.isInRange(value, min, max)
    return type(value) == "number" and value >= min and value <= max
end

-- Display Module
local Display = {}

function Display.showMenu()
    print("=== Calculator Menu ===")
    print("1. Basic Arithmetic")
    print("2. Advanced Operations")
    print("3. Scientific Functions")
    print("4. Batch Calculations")
    print("5. Exit")
    print("")
end

function Display.showBasicMenu()
    print("=== Basic Arithmetic ===")
    print("1. Addition (+)")
    print("2. Subtraction (-)")
    print("3. Multiplication (*)")
    print("4. Division (/)")
    print("5. Power (^)")
    print("6. Modulo (%)")
    print("7. Back to main menu")
    print("")
end

function Display.showAdvancedMenu()
    print("=== Advanced Operations ===")
    print("1. Square Root")
    print("2. Factorial")
    print("3. Absolute Value")
    print("4. Round to Integer")
    print("5. Back to main menu")
    print("")
end

function Display.showScientificMenu()
    print("=== Scientific Functions ===")
    print("1. Sine (sin)")
    print("2. Cosine (cos)")
    print("3. Tangent (tan)")
    print("4. Natural Logarithm (ln)")
    print("5. Exponential (e^x)")
    print("6. Back to main menu")
    print("")
end

function Display.showResult(operation, result, error)
    if error then
        print(string.format("Error: %s", error))
    else
        print(string.format("Result: %s = %.6f", operation, result))
    end
    print("")
end

-- Input Module
local Input = {}

function Input.getNumber(prompt)
    io.write(prompt)
    local input = io.read()
    local number = tonumber(input)
    if not number then
        return nil, "Invalid number"
    end
    return number
end

function Input.getTwoNumbers()
    local num1, err1 = Input.getNumber("Enter first number: ")
    if err1 then
        return nil, nil, err1
    end
    
    local num2, err2 = Input.getNumber("Enter second number: ")
    if err2 then
        return nil, nil, err2
    end
    
    return num1, num2
end

function Input.getOneNumber()
    local num, err = Input.getNumber("Enter number: ")
    if err then
        return nil, err
    end
    return num
end

-- Basic Arithmetic Module
local BasicArithmetic = {}

function BasicArithmetic.run()
    while true do
        Display.showBasicMenu()
        io.write("Enter your choice (1-7): ")
        local choice = tonumber(io.read())
        
        if choice == 7 then
            break
        elseif choice >= 1 and choice <= 6 then
            local num1, num2, err = Input.getTwoNumbers()
            if err then
                print(string.format("Error: %s", err))
                print("")
            else
                local result, error
                local operation
                
                if choice == 1 then
                    result = MathOps.add(num1, num2)
                    operation = string.format("%.2f + %.2f", num1, num2)
                elseif choice == 2 then
                    result = MathOps.subtract(num1, num2)
                    operation = string.format("%.2f - %.2f", num1, num2)
                elseif choice == 3 then
                    result = MathOps.multiply(num1, num2)
                    operation = string.format("%.2f * %.2f", num1, num2)
                elseif choice == 4 then
                    result, error = MathOps.divide(num1, num2)
                    operation = string.format("%.2f / %.2f", num1, num2)
                elseif choice == 5 then
                    result = MathOps.power(num1, num2)
                    operation = string.format("%.2f ^ %.2f", num1, num2)
                elseif choice == 6 then
                    result, error = MathOps.modulo(num1, num2)
                    operation = string.format("%.2f %% %.2f", num1, num2)
                end
                
                Display.showResult(operation, result, error)
            end
        else
            print("Invalid choice! Please enter 1-7.")
            print("")
        end
    end
end

-- Advanced Operations Module
local AdvancedOps = {}

function AdvancedOps.run()
    while true do
        Display.showAdvancedMenu()
        io.write("Enter your choice (1-5): ")
        local choice = tonumber(io.read())
        
        if choice == 5 then
            break
        elseif choice >= 1 and choice <= 4 then
            local num, err = Input.getOneNumber()
            if err then
                print(string.format("Error: %s", err))
                print("")
            else
                local result, error
                local operation
                
                if choice == 1 then
                    result, error = MathOps.sqrt(num)
                    operation = string.format("sqrt(%.2f)", num)
                elseif choice == 2 then
                    result, error = MathOps.factorial(num)
                    operation = string.format("%d!", num)
                elseif choice == 3 then
                    result = math.abs(num)
                    operation = string.format("|%.2f|", num)
                elseif choice == 4 then
                    result = math.floor(num + 0.5)
                    operation = string.format("round(%.2f)", num)
                end
                
                Display.showResult(operation, result, error)
            end
        else
            print("Invalid choice! Please enter 1-5.")
            print("")
        end
    end
end

-- Scientific Functions Module
local ScientificOps = {}

function ScientificOps.run()
    while true do
        Display.showScientificMenu()
        io.write("Enter your choice (1-6): ")
        local choice = tonumber(io.read())
        
        if choice == 6 then
            break
        elseif choice >= 1 and choice <= 5 then
            local num, err = Input.getOneNumber()
            if err then
                print(string.format("Error: %s", err))
                print("")
            else
                local result
                local operation
                
                if choice == 1 then
                    result = math.sin(num)
                    operation = string.format("sin(%.2f)", num)
                elseif choice == 2 then
                    result = math.cos(num)
                    operation = string.format("cos(%.2f)", num)
                elseif choice == 3 then
                    result = math.tan(num)
                    operation = string.format("tan(%.2f)", num)
                elseif choice == 4 then
                    if num <= 0 then
                        Display.showResult(string.format("ln(%.2f)", num), nil, "Cannot take logarithm of non-positive number")
                    else
                        result = math.log(num)
                        operation = string.format("ln(%.2f)", num)
                        Display.showResult(operation, result)
                    end
                    goto continue
                elseif choice == 5 then
                    result = math.exp(num)
                    operation = string.format("e^(%.2f)", num)
                end
                
                Display.showResult(operation, result)
                ::continue::
            end
        else
            print("Invalid choice! Please enter 1-6.")
            print("")
        end
    end
end

-- Batch Calculations Module
local BatchCalc = {}

function BatchCalc.run()
    print("=== Batch Calculations ===")
    print("Enter numbers (enter 'done' to finish):")
    print("")
    
    local numbers = {}
    local count = 0
    
    while true do
        io.write(string.format("Enter number %d: ", count + 1))
        local input = io.read()
        
        if input == "done" then
            break
        end
        
        local num = tonumber(input)
        if num then
            count = count + 1
            numbers[count] = num
        else
            print("Invalid number! Please enter a valid number or 'done'.")
        end
    end
    
    if count > 0 then
        print("")
        print("=== Batch Results ===")
        
        local sum = 0
        local min = numbers[1]
        local max = numbers[1]
        
        for i = 1, count do
            sum = sum + numbers[i]
            if numbers[i] < min then min = numbers[i] end
            if numbers[i] > max then max = numbers[i] end
        end
        
        local average = sum / count
        
        print(string.format("Count: %d", count))
        print(string.format("Sum: %.2f", sum))
        print(string.format("Average: %.2f", average))
        print(string.format("Minimum: %.2f", min))
        print(string.format("Maximum: %.2f", max))
        print(string.format("Range: %.2f", max - min))
        
        print("")
        print("All numbers:")
        for i = 1, count do
            io.write(string.format("%.2f ", numbers[i]))
            if i % 5 == 0 then
                print()
            end
        end
        print()
    else
        print("No numbers entered.")
    end
    
    print("")
end

-- Main Program
local function main()
    while true do
        Display.showMenu()
        io.write("Enter your choice (1-5): ")
        local choice = tonumber(io.read())
        
        if choice == 1 then
            BasicArithmetic.run()
        elseif choice == 2 then
            AdvancedOps.run()
        elseif choice == 3 then
            ScientificOps.run()
        elseif choice == 4 then
            BatchCalc.run()
        elseif choice == 5 then
            print("Thank you for using Modular Calculator!")
            break
        else
            print("Invalid choice! Please enter 1-5.")
            print("")
        end
    end
end

-- Run the program
main()

-- ============================================================================
-- EXPECTED OUTPUT:
-- === Modular Calculator ===
--
-- === Calculator Menu ===
-- 1. Basic Arithmetic
-- 2. Advanced Operations
-- 3. Scientific Functions
-- 4. Batch Calculations
-- 5. Exit
--
-- Enter your choice (1-5): 1
--
-- === Basic Arithmetic ===
-- 1. Addition (+)
-- 2. Subtraction (-)
-- 3. Multiplication (*)
-- 4. Division (/)
-- 5. Power (^)
-- 6. Modulo (%)
-- 7. Back to main menu
--
-- Enter your choice (1-7): 1
-- Enter first number: 15
-- Enter second number: 7
-- Result: 15.00 + 7.00 = 22.000000
--
-- Enter your choice (1-7): 7
--
-- === Calculator Menu ===
-- 1. Basic Arithmetic
-- 2. Advanced Operations
-- 3. Scientific Functions
-- 4. Batch Calculations
-- 5. Exit
--
-- Enter your choice (1-5): 5
-- Thank you for using Modular Calculator!
-- ============================================================================ 