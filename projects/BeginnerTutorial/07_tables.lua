-- Lesson 7: Tables
-- Tables are Lua's main data structure (like arrays and dictionaries)

print("--- Creating Tables ---")
-- Empty table
empty_table = {}

-- Table with values (array-like)
fruits = {"apple", "banana", "orange", "grape"}

-- Table with key-value pairs (dictionary-like)
person = {
    name = "John",
    age = 30,
    city = "New York"
}

print("Empty table:", empty_table)
print("Fruits table:", fruits)
print("Person table:", person)

print("\n--- Accessing Table Elements ---")
-- Array-like access (1-indexed in Lua!)
print("First fruit:", fruits[1])
print("Second fruit:", fruits[2])
print("Last fruit:", fruits[4])

-- Dictionary-like access
print("Person's name:", person.name)
print("Person's age:", person["age"])  -- Alternative syntax

print("\n--- Table Length ---")
print("Number of fruits:", #fruits)
-- Note: # operator works for array-like tables

print("\n--- Adding Elements ---")
-- Add to end of array
fruits[5] = "strawberry"
table.insert(fruits, "blueberry")  -- Another way to add

print("After adding fruits:")
for i = 1, #fruits do
    print(i, fruits[i])
end

-- Add to dictionary
person.job = "Engineer"
person["salary"] = 75000

print("\nUpdated person:")
print("Name:", person.name)
print("Job:", person.job)
print("Salary:", person.salary)

print("\n--- Removing Elements ---")
-- Remove from array
table.remove(fruits, 2)  -- Remove element at index 2
print("After removing second fruit:")
for i = 1, #fruits do
    print(i, fruits[i])
end

-- Remove from dictionary
person.salary = nil  -- Set to nil to remove
print("Salary after removal:", person.salary)

print("\n--- Iterating Through Tables ---")
-- For array-like tables
print("All fruits:")
for i = 1, #fruits do
    print(i .. ":", fruits[i])
end

-- Alternative for arrays
print("\nUsing ipairs:")
for index, value in ipairs(fruits) do
    print(index .. ":", value)
end

-- For dictionary-like tables
print("\nPerson details:")
for key, value in pairs(person) do
    print(key .. ":", value)
end

print("\n--- Nested Tables ---")
-- Tables can contain other tables
students = {
    {name = "Alice", grade = 95},
    {name = "Bob", grade = 87},
    {name = "Charlie", grade = 92}
}

print("Students:")
for i = 1, #students do
    local student = students[i]
    print(student.name .. " - Grade: " .. student.grade)
end

print("\n--- Table as Function Arguments ---")
function print_table(t)
    for key, value in pairs(t) do
        print(key .. ":", value)
    end
end

colors = {red = "#FF0000", green = "#00FF00", blue = "#0000FF"}
print("Colors:")
print_table(colors)

print("\n--- Table Functions ---")
numbers = {3, 1, 4, 1, 5, 9, 2, 6}
print("Original numbers:")
for i, num in ipairs(numbers) do
    print(i, num)
end

-- Sort table
table.sort(numbers)
print("\nSorted numbers:")
for i, num in ipairs(numbers) do
    print(i, num)
end

-- Concatenate array elements into string
text_array = {"Hello", "world", "from", "Lua"}
result = table.concat(text_array, " ")
print("\nConcatenated:", result)

print("\n--- Multi-dimensional Tables ---")
-- 2D table (matrix)
matrix = {
    {1, 2, 3},
    {4, 5, 6},
    {7, 8, 9}
}

print("3x3 Matrix:")
for row = 1, #matrix do
    for col = 1, #matrix[row] do
        io.write(matrix[row][col] .. " ")
    end
    print()
end

print("\n--- Table Copying ---")
-- Shallow copy
original = {a = 1, b = 2, c = 3}
copy = {}
for key, value in pairs(original) do
    copy[key] = value
end

print("Original:", original.a, original.b, original.c)
print("Copy:", copy.a, copy.b, copy.c)

-- Modify copy
copy.a = 10
print("After modifying copy:")
print("Original:", original.a, original.b, original.c)
print("Copy:", copy.a, copy.b, copy.c)

-- Exercise: Create a simple phone book
-- Store names as keys and phone numbers as values
-- Add a function to look up a phone number by name
print("\n--- Exercise: Phone Book ---")
-- phone_book = {
--     ["John Doe"] = "555-1234",
--     ["Jane Smith"] = "555-5678",
--     ["Bob Johnson"] = "555-9012"
-- }
-- 
-- function lookup_phone(name)
--     if phone_book[name] then
--         return phone_book[name]
--     else
--         return "Not found"
--     end
-- end
-- 
-- print("John's phone:", lookup_phone("John Doe"))
-- print("Alice's phone:", lookup_phone("Alice Brown")) 