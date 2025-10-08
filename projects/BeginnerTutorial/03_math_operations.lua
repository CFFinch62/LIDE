-- Lesson 3: Math Operations
-- Lua can perform mathematical calculations

-- Basic arithmetic operators
a = 10
b = 3

print("--- Basic Math Operations ---")
print("a =", a)
print("b =", b)
print()

-- Addition
result = a + b
print("Addition: a + b =", result)

-- Subtraction
result = a - b
print("Subtraction: a - b =", result)

-- Multiplication
result = a * b
print("Multiplication: a * b =", result)

-- Division
result = a / b
print("Division: a / b =", result)

-- Modulo (remainder after division)
result = a % b
print("Modulo: a % b =", result)

-- Exponentiation (power)
result = a ^ b
print("Exponentiation: a ^ b =", result)

-- Floor division (rounds down to nearest integer)
result = a // b
print("Floor division: a // b =", result)

print("\n--- Order of Operations ---")
-- Lua follows standard math order: parentheses, exponents, multiplication/division, addition/subtraction
calculation = 2 + 3 * 4
print("2 + 3 * 4 =", calculation)  -- Result: 14 (not 20)

calculation = (2 + 3) * 4
print("(2 + 3) * 4 =", calculation)  -- Result: 20

print("\n--- Working with Decimals ---")
x = 7.5
y = 2.3
print("x =", x)
print("y =", y)
print("x + y =", x + y)
print("x * y =", x * y)

print("\n--- Math Functions ---")
-- Lua provides built-in math functions
number = -5.7
print("Original number:", number)
print("Absolute value:", math.abs(number))
print("Floor (round down):", math.floor(number))
print("Ceiling (round up):", math.ceil(number))
print("Square root of 16:", math.sqrt(16))
print("Random number (0-1):", math.random())
print("Random number (1-10):", math.random(1, 10))

-- Exercise: Calculate the area of a circle with radius 5
-- Formula: area = π * radius²
-- Use math.pi for π
radius = 5
-- area = math.pi * radius ^ 2
-- print("Area of circle:", area) 