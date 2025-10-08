-- Lesson 6: Loops
-- Repeating code multiple times

print("--- While Loop ---")
-- While loop repeats as long as condition is true
count = 1
while count <= 5 do
    print("Count:", count)
    count = count + 1  -- Important: increment the counter!
end

print("\n--- For Loop (Numeric) ---")
-- For loop with start, end, and optional step
print("Counting from 1 to 5:")
for i = 1, 5 do
    print("i =", i)
end

print("\nCounting from 10 to 1 (step -1):")
for i = 10, 1, -1 do
    print("i =", i)
end

print("\nCounting by 2s:")
for i = 2, 10, 2 do
    print("i =", i)
end

print("\n--- Repeat-Until Loop ---")
-- Repeat-until loop runs at least once, then checks condition
number = 1
repeat
    print("Number:", number)
    number = number + 1
until number > 3

print("\n--- Nested Loops ---")
-- Loops inside loops
print("Multiplication table (3x3):")
for row = 1, 3 do
    for col = 1, 3 do
        result = row * col
        io.write(result .. "\t")  -- io.write doesn't add newline
    end
    print()  -- Add newline after each row
end

print("\n--- Loop Control ---")
-- Break: exit the loop early
print("Finding first number divisible by 7:")
for i = 1, 20 do
    if i % 7 == 0 then
        print("Found:", i)
        break  -- Exit the loop
    end
end

-- Continue equivalent (using goto in Lua 5.2+)
print("\nPrinting only even numbers from 1 to 10:")
for i = 1, 10 do
    if i % 2 == 1 then
        goto continue  -- Skip odd numbers
    end
    print("Even:", i)
    ::continue::
end

print("\n--- Practical Examples ---")

-- Example 1: Sum of numbers
sum = 0
for i = 1, 10 do
    sum = sum + i
end
print("Sum of 1 to 10:", sum)

-- Example 2: Factorial
number = 5
factorial = 1
for i = 1, number do
    factorial = factorial * i
end
print("Factorial of " .. number .. ":", factorial)

-- Example 3: Countdown
print("\nCountdown:")
for i = 5, 1, -1 do
    print(i)
end
print("Blast off!")

-- Example 4: Pattern printing
print("\nTriangle pattern:")
for i = 1, 5 do
    for j = 1, i do
        io.write("* ")
    end
    print()
end

print("\n--- Infinite Loop Prevention ---")
-- Always make sure your loop condition will eventually become false!
-- This would be an infinite loop (DON'T RUN):
-- while true do
--     print("This runs forever!")
-- end

-- Safe version with break condition:
counter = 0
while true do
    counter = counter + 1
    print("Counter:", counter)
    if counter >= 3 then
        break
    end
end

-- Exercise: Create a program that prints the first 10 Fibonacci numbers
-- Fibonacci sequence: 0, 1, 1, 2, 3, 5, 8, 13, 21, 34, ...
-- Each number is the sum of the two preceding ones
print("\n--- Exercise: Fibonacci Sequence ---")
-- a, b = 0, 1
-- print("Fibonacci sequence:")
-- print(a)  -- First number
-- print(b)  -- Second number
-- for i = 3, 10 do
--     c = a + b
--     print(c)
--     a, b = b, c  -- Update for next iteration
-- end 