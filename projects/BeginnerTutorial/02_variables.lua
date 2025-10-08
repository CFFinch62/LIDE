-- Lesson 2: Variables and Data Types
-- Variables are like containers that store values

-- Creating variables (no need to declare type in Lua!)
name = "Alice"
age = 25
height = 5.6
is_student = true

-- Print variables
print("Name:", name)
print("Age:", age)
print("Height:", height)
print("Is student:", is_student)

-- You can change variable values
age = 26
print("New age:", age)

-- Lua has several data types:
-- 1. String (text)
favorite_color = "blue"
message = 'Single quotes work too!'

-- 2. Number (integers and decimals)
score = 100
pi = 3.14159

-- 3. Boolean (true or false)
is_sunny = true
is_raining = false

-- 4. Nil (represents "nothing" or "empty")
empty_value = nil

-- Print all data types
print("\n--- Data Types ---")
print("String:", favorite_color)
print("Number:", score)
print("Boolean:", is_sunny)
print("Nil:", empty_value)

-- You can check the type of a variable
print("\n--- Type Checking ---")
print("Type of name:", type(name))
print("Type of age:", type(age))
print("Type of is_student:", type(is_student))
print("Type of empty_value:", type(empty_value))

-- Exercise: Create your own variables below
-- Try creating a variable for your favorite food, lucky number, and whether you like programming 