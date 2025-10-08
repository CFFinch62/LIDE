--[[
    Tables Example
    Demonstrates the usage of tables, Lua's main data structure
]]

-- Creating a simple table
local colors = {"red", "green", "blue", "yellow"}

-- Accessing by index (Lua arrays are 1-indexed)
print("First color:", colors[1])  -- red
print("Last color:", colors[4])   -- yellow

-- Iterating over array elements
print("\nAll colors:")
for i, color in ipairs(colors) do
    print(i, color)
end

-- Tables as dictionaries (key-value pairs)
local person = {
    name = "John Doe",
    age = 30,
    occupation = "Programmer",
    languages = {"Lua", "Python", "JavaScript"}
}

-- Accessing table fields
print("\nPerson details:")
print("Name:", person.name)        -- Using dot notation
print("Age:", person["age"])       -- Using square bracket notation

-- Adding new fields dynamically
person.email = "john@example.com"
print("Email:", person.email)

-- Nested tables
print("\nProgramming languages:")
for i, lang in ipairs(person.languages) do
    print(i, lang)
end

-- Iterating over all key-value pairs
print("\nAll person attributes:")
for key, value in pairs(person) do
    if type(value) ~= "table" then  -- Skip nested tables for clarity
        print(key, "=", value)
    end
end

-- Tables as objects with methods
local circle = {
    radius = 5,
    
    -- Method to calculate area
    area = function(self)
        return math.pi * self.radius^2
    end,
    
    -- Method to calculate circumference
    circumference = function(self)
        return 2 * math.pi * self.radius
    end
}

-- Alternative method definition syntax using colon (automatically includes self)
function circle:diameter()
    return 2 * self.radius
end

print("\nCircle calculations:")
print("Radius:", circle.radius)
print("Diameter:", circle:diameter())
print("Area:", circle:area())
print("Circumference:", circle:circumference())

-- Metatables for advanced behavior
local mt = {
    -- Define addition for two point tables
    __add = function(p1, p2)
        return {x = p1.x + p2.x, y = p1.y + p2.y}
    end,
    
    -- Define string representation
    __tostring = function(p)
        return "(" .. p.x .. ", " .. p.y .. ")"
    end
}

-- Create two points
local p1 = {x = 10, y = 20}
local p2 = {x = 5, y = 7}

-- Set the metatable
setmetatable(p1, mt)
setmetatable(p2, mt)

-- Now we can add points and print them directly
local p3 = p1 + p2
print("\nPoint operations:")
print("p1 =", p1)
print("p2 =", p2)
print("p1 + p2 =", p3)

print("\nPress Enter to exit...")
io.read()
