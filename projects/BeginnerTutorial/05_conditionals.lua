-- Lesson 5: Conditional Statements
-- Making decisions in your programs

print("--- Basic If Statement ---")
age = 18

if age >= 18 then
    print("You are an adult!")
end

print("\n--- If-Else Statement ---")
temperature = 75

if temperature > 80 then
    print("It's hot outside!")
else
    print("It's not too hot.")
end

print("\n--- If-Elseif-Else Statement ---")
score = 85

if score >= 90 then
    print("Grade: A")
elseif score >= 80 then
    print("Grade: B")
elseif score >= 70 then
    print("Grade: C")
elseif score >= 60 then
    print("Grade: D")
else
    print("Grade: F")
end

print("\n--- Comparison Operators ---")
a = 10
b = 5

print("a =", a, ", b =", b)
print("a == b (equal):", a == b)
print("a ~= b (not equal):", a ~= b)
print("a > b (greater than):", a > b)
print("a < b (less than):", a < b)
print("a >= b (greater or equal):", a >= b)
print("a <= b (less or equal):", a <= b)

print("\n--- Logical Operators ---")
sunny = true
warm = true
cold = false

print("sunny =", sunny)
print("warm =", warm)
print("cold =", cold)

-- AND operator (and)
if sunny and warm then
    print("Perfect day for a picnic!")
end

-- OR operator (or)
if sunny or warm then
    print("It's a nice day!")
end

-- NOT operator (not)
if not cold then
    print("It's not cold!")
end

print("\n--- Complex Conditions ---")
hour = 14  -- 2 PM in 24-hour format

if hour >= 6 and hour < 12 then
    print("Good morning!")
elseif hour >= 12 and hour < 18 then
    print("Good afternoon!")
elseif hour >= 18 and hour < 22 then
    print("Good evening!")
else
    print("Good night!")
end

print("\n--- String Comparisons ---")
password = "secret123"
user_input = "secret123"

if user_input == password then
    print("Access granted!")
else
    print("Access denied!")
end

print("\n--- Checking for Nil ---")
name = nil

if name then
    print("Hello, " .. name)
else
    print("Name is not set")
end

-- Set a name and try again
name = "Alice"
if name then
    print("Hello, " .. name)
else
    print("Name is not set")
end

print("\n--- Nested If Statements ---")
weather = "sunny"
temperature = 75

if weather == "sunny" then
    if temperature > 70 then
        print("Great day for outdoor activities!")
    else
        print("Sunny but a bit cool.")
    end
else
    print("Not sunny today.")
end

-- Exercise: Create a simple calculator
-- Ask for two numbers and an operation (+, -, *, /)
-- Use if statements to perform the correct operation
num1 = 10
num2 = 5
operation = "+"

-- if operation == "+" then
--     result = num1 + num2
--     print(num1 .. " + " .. num2 .. " = " .. result)
-- elseif operation == "-" then
--     result = num1 - num2
--     print(num1 .. " - " .. num2 .. " = " .. result)
-- elseif operation == "*" then
--     result = num1 * num2
--     print(num1 .. " * " .. num2 .. " = " .. result)
-- elseif operation == "/" then
--     if num2 ~= 0 then
--         result = num1 / num2
--         print(num1 .. " / " .. num2 .. " = " .. result)
--     else
--         print("Error: Cannot divide by zero!")
--     end
-- else
--     print("Unknown operation: " .. operation)
-- end 