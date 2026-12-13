-- ============================================================================
-- SIMPLE CALCULATOR
-- ============================================================================
-- This program demonstrates basic arithmetic operations with input validation
-- Shows: INPUT/OUTPUT, IF-THEN-ELSE, error handling
-- ============================================================================

print("=== Simple Calculator ===")
print("This program performs basic arithmetic operations")
print("")

-- Main program loop
local continue = true

while continue do
    -- Get first number
    io.write("Enter first number: ")
    local num1 = tonumber(io.read())
    
    -- Validate first number
    if not num1 then
        print("Error: Invalid number!")
        goto continue
    end
    
    -- Get operation
    io.write("Enter operation (+, -, *, /, ^): ")
    local operation = io.read()
    
    -- Get second number
    io.write("Enter second number: ")
    local num2 = tonumber(io.read())
    
    -- Validate second number
    if not num2 then
        print("Error: Invalid number!")
        goto continue
    end
    
    -- Perform calculation based on operation
    local result
    if operation == "+" then
        result = num1 + num2
        print(string.format("%.2f + %.2f = %.2f", num1, num2, result))
    elseif operation == "-" then
        result = num1 - num2
        print(string.format("%.2f - %.2f = %.2f", num1, num2, result))
    elseif operation == "*" then
        result = num1 * num2
        print(string.format("%.2f * %.2f = %.2f", num1, num2, result))
    elseif operation == "/" then
        if num2 ~= 0 then
            result = num1 / num2
            print(string.format("%.2f / %.2f = %.2f", num1, num2, result))
        else
            print("Error: Division by zero!")
        end
    elseif operation == "^" then
        result = num1 ^ num2
        print(string.format("%.2f ^ %.2f = %.2f", num1, num2, result))
    else
        print("Error: Invalid operation!")
    end
    
    print("")
    io.write("Continue? (y/n): ")
    local response = io.read()
    continue = (response == "y" or response == "Y")
    print("")
    
    ::continue::
end

print("Thank you for using Simple Calculator!")

-- ============================================================================
-- EXPECTED OUTPUT:
-- === Simple Calculator ===
-- This program performs basic arithmetic operations
--
-- Enter first number: 15
-- Enter operation (+, -, *, /, ^): +
-- Enter second number: 7
-- 15.00 + 7.00 = 22.00
--
-- Continue? (y/n): n
--
-- Thank you for using Simple Calculator!
-- ============================================================================ 