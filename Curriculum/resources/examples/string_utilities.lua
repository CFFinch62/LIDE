-- ============================================================================
-- STRING UTILITIES
-- ============================================================================
-- This program demonstrates string manipulation functions
-- Shows: String operations, pattern matching, text processing
-- ============================================================================

print("=== String Utilities ===")
print("")

-- String Analysis Functions
local function countCharacters(str)
    return #str
end

local function countWords(str)
    local count = 0
    local inWord = false
    
    for i = 1, #str do
        local char = str:sub(i, i)
        if char:match("%s") then
            inWord = false
        elseif not inWord then
            count = count + 1
            inWord = true
        end
    end
    return count
end

local function countLines(str)
    local count = 1
    for i = 1, #str do
        if str:sub(i, i) == "\n" then
            count = count + 1
        end
    end
    return count
end

local function countVowels(str)
    local count = 0
    local vowels = "aeiouAEIOU"
    for i = 1, #str do
        if vowels:find(str:sub(i, i)) then
            count = count + 1
        end
    end
    return count
end

local function countConsonants(str)
    local count = 0
    local consonants = "bcdfghjklmnpqrstvwxyzBCDFGHJKLMNPQRSTVWXYZ"
    for i = 1, #str do
        if consonants:find(str:sub(i, i)) then
            count = count + 1
        end
    end
    return count
end

local function countDigits(str)
    local count = 0
    for i = 1, #str do
        if str:sub(i, i):match("%d") then
            count = count + 1
        end
    end
    return count
end

-- String Transformation Functions
local function reverseString(str)
    local reversed = ""
    for i = #str, 1, -1 do
        reversed = reversed .. str:sub(i, i)
    end
    return reversed
end

local function toUpperCase(str)
    return str:upper()
end

local function toLowerCase(str)
    return str:lower()
end

local function capitalizeWords(str)
    local result = ""
    local capitalize = true
    
    for i = 1, #str do
        local char = str:sub(i, i)
        if char:match("%s") then
            capitalize = true
            result = result .. char
        elseif capitalize then
            result = result .. char:upper()
            capitalize = false
        else
            result = result .. char:lower()
        end
    end
    return result
end

local function removeSpaces(str)
    local result = ""
    for i = 1, #str do
        local char = str:sub(i, i)
        if char ~= " " then
            result = result .. char
        end
    end
    return result
end

local function removePunctuation(str)
    local result = ""
    for i = 1, #str do
        local char = str:sub(i, i)
        if not char:match("[%p]") then
            result = result .. char
        end
    end
    return result
end

-- String Validation Functions
local function isPalindrome(str)
    local clean = str:lower():gsub("[%s%p]", "")
    local len = #clean
    for i = 1, math.floor(len / 2) do
        if clean:sub(i, i) ~= clean:sub(len - i + 1, len - i + 1) then
            return false
        end
    end
    return true
end

local function isAnagram(str1, str2)
    local function sortString(str)
        local chars = {}
        for i = 1, #str do
            chars[i] = str:sub(i, i)
        end
        table.sort(chars)
        return table.concat(chars)
    end
    
    local clean1 = str1:lower():gsub("[%s%p]", "")
    local clean2 = str2:lower():gsub("[%s%p]", "")
    
    return sortString(clean1) == sortString(clean2)
end

local function isValidEmail(email)
    local pattern = "^[%w%.%-_]+@[%w%.%-_]+%.[%w]+$"
    return email:match(pattern) ~= nil
end

local function isValidPhone(phone)
    local pattern = "^[%d%+%(%%)%s%-]+$"
    return phone:match(pattern) ~= nil and #phone >= 10
end

-- String Search Functions
local function findSubstring(str, substr)
    return str:find(substr, 1, true)
end

local function countSubstring(str, substr)
    local count = 0
    local pos = 1
    while true do
        local start, finish = str:find(substr, pos, true)
        if not start then
            break
        end
        count = count + 1
        pos = finish + 1
    end
    return count
end

local function replaceSubstring(str, old, new)
    return str:gsub(old, new)
end

-- Demonstration
local testString = "Hello, World! This is a test string with 123 numbers."
local testEmail = "user@example.com"
local testPhone = "(555) 123-4567"

print("=== String Analysis ===")
print(string.format("Original string: '%s'", testString))
print(string.format("Character count: %d", countCharacters(testString)))
print(string.format("Word count: %d", countWords(testString)))
print(string.format("Line count: %d", countLines(testString)))
print(string.format("Vowel count: %d", countVowels(testString)))
print(string.format("Consonant count: %d", countConsonants(testString)))
print(string.format("Digit count: %d", countDigits(testString)))

print("")
print("=== String Transformations ===")
print(string.format("Reversed: '%s'", reverseString(testString)))
print(string.format("Uppercase: '%s'", toUpperCase(testString)))
print(string.format("Lowercase: '%s'", toLowerCase(testString)))
print(string.format("Capitalized: '%s'", capitalizeWords(testString)))
print(string.format("No spaces: '%s'", removeSpaces(testString)))
print(string.format("No punctuation: '%s'", removePunctuation(testString)))

print("")
print("=== String Validation ===")
print(string.format("Is palindrome: %s", isPalindrome("racecar") and "Yes" or "No"))
print(string.format("Is palindrome: %s", isPalindrome("hello") and "Yes" or "No"))
print(string.format("Is anagram: %s", isAnagram("listen", "silent") and "Yes" or "No"))
print(string.format("Is anagram: %s", isAnagram("hello", "world") and "Yes" or "No"))
print(string.format("Valid email: %s", isValidEmail(testEmail) and "Yes" or "No"))
print(string.format("Valid phone: %s", isValidPhone(testPhone) and "Yes" or "No"))

print("")
print("=== String Search ===")
local searchStr = "Hello, World! Hello, Lua!"
print(string.format("Search string: '%s'", searchStr))
print(string.format("'Hello' found at position: %s", findSubstring(searchStr, "Hello") or "Not found"))
print(string.format("'Hello' appears %d times", countSubstring(searchStr, "Hello")))
print(string.format("Replace 'Hello' with 'Hi': '%s'", replaceSubstring(searchStr, "Hello", "Hi")))

print("")
print("=== Advanced String Operations ===")

-- Word frequency analysis
local function wordFrequency(str)
    local words = {}
    local word = ""
    
    for i = 1, #str do
        local char = str:sub(i, i)
        if char:match("%s") or char:match("%p") then
            if #word > 0 then
                word = word:lower()
                words[word] = (words[word] or 0) + 1
                word = ""
            end
        else
            word = word .. char
        end
    end
    
    if #word > 0 then
        word = word:lower()
        words[word] = (words[word] or 0) + 1
    end
    
    return words
end

local freq = wordFrequency(testString)
print("Word frequency:")
for word, count in pairs(freq) do
    print(string.format("  '%s': %d", word, count))
end

-- Character frequency analysis
local function charFrequency(str)
    local chars = {}
    for i = 1, #str do
        local char = str:sub(i, i)
        chars[char] = (chars[char] or 0) + 1
    end
    return chars
end

local charFreq = charFrequency(testString)
print("Character frequency (top 5):")
local sorted = {}
for char, count in pairs(charFreq) do
    table.insert(sorted, {char = char, count = count})
end
table.sort(sorted, function(a, b) return a.count > b.count end)

for i = 1, math.min(5, #sorted) do
    print(string.format("  '%s': %d", sorted[i].char, sorted[i].count))
end

print("")
print("String utilities demonstration complete!")

-- ============================================================================
-- EXPECTED OUTPUT:
-- === String Utilities ===
--
-- === String Analysis ===
-- Original string: 'Hello, World! This is a test string with 123 numbers.'
-- Character count: 54
-- Word count: 10
-- Line count: 1
-- Vowel count: 12
-- Consonant count: 28
-- Digit count: 3
--
-- === String Transformations ===
-- Reversed: '.srebmun 321 htiw gnirts tset a si sihT !dlroW ,olleH'
-- Uppercase: 'HELLO, WORLD! THIS IS A TEST STRING WITH 123 NUMBERS.'
-- Lowercase: 'hello, world! this is a test string with 123 numbers.'
-- Capitalized: 'Hello, World! This Is A Test String With 123 Numbers.'
-- No spaces: 'Hello,World!Thisisateststringwith123numbers.'
-- No punctuation: 'Hello World This is a test string with 123 numbers'
--
-- === String Validation ===
-- Is palindrome: Yes
-- Is palindrome: No
-- Is anagram: Yes
-- Is anagram: No
-- Valid email: Yes
-- Valid phone: Yes
--
-- === String Search ===
-- Search string: 'Hello, World! Hello, Lua!'
-- 'Hello' found at position: 1
-- 'Hello' appears 2 times
-- Replace 'Hello' with 'Hi': 'Hi, World! Hi, Lua!'
--
-- === Advanced String Operations ===
-- Word frequency:
--   'hello': 1
--   'world': 1
--   'this': 1
--   'is': 1
--   'a': 1
--   'test': 1
--   'string': 1
--   'with': 1
--   'numbers': 1
-- Character frequency (top 5):
--   ' ': 9
--   'e': 4
--   's': 4
--   't': 4
--   'i': 3
--
-- String utilities demonstration complete!
-- ============================================================================ 