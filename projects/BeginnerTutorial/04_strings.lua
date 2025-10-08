-- Lesson 4: Working with Strings
-- Strings are sequences of characters (text)

print("--- Creating Strings ---")
-- Different ways to create strings
name = "John"
city = 'New York'
message = [[This is a 
multi-line string]]

print("Name:", name)
print("City:", city)
print("Message:", message)

print("\n--- String Concatenation ---")
-- Joining strings together with .. operator
first_name = "Jane"
last_name = "Doe"
full_name = first_name .. " " .. last_name
print("Full name:", full_name)

-- You can concatenate strings and numbers
age = 25
intro = "I am " .. age .. " years old"
print(intro)

print("\n--- String Length ---")
text = "Hello, Lua!"
print("Text:", text)
print("Length:", #text)  -- # operator gets string length

print("\n--- String Functions ---")
sample = "  Hello World  "
print("Original:", "'" .. sample .. "'")

-- Remove whitespace from beginning and end
print("Trimmed:", "'" .. sample:match("^%s*(.-)%s*$") .. "'")

-- Convert to uppercase and lowercase
print("Uppercase:", string.upper(sample))
print("Lowercase:", string.lower(sample))

-- Find substring
text = "Programming is fun"
print("Text:", text)
print("Find 'gram':", string.find(text, "gram"))
print("Find 'xyz':", string.find(text, "xyz"))

-- Replace substring
new_text = string.gsub(text, "fun", "awesome")
print("Replace 'fun' with 'awesome':", new_text)

-- Extract substring
substring = string.sub(text, 1, 11)  -- Characters 1 to 11
print("First 11 characters:", substring)

print("\n--- String Formatting ---")
-- Using string.format for formatted output
name = "Alice"
score = 95.5
formatted = string.format("Student: %s, Score: %.1f%%", name, score)
print(formatted)

-- Common format specifiers:
-- %s = string
-- %d = integer
-- %f = float
-- %.1f = float with 1 decimal place

print("\n--- Escape Characters ---")
-- Special characters in strings
print("Quote: \"Hello\"")  -- \" for quote inside string
print("Backslash: \\")     -- \\ for backslash
print("New line:\nSecond line")  -- \n for new line
print("Tab:\tTabbed text")  -- \t for tab

print("\n--- String Comparison ---")
str1 = "apple"
str2 = "banana"
str3 = "apple"

print("str1:", str1)
print("str2:", str2)
print("str3:", str3)
print("str1 == str2:", str1 == str2)
print("str1 == str3:", str1 == str3)
print("str1 < str2:", str1 < str2)  -- Alphabetical comparison

-- Exercise: Create a program that takes a first name and last name
-- and creates an email address in the format: firstname.lastname@example.com
first = "john"
last = "smith"
-- email = string.lower(first) .. "." .. string.lower(last) .. "@example.com"
-- print("Email:", email) 