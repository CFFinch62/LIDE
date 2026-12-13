-- ============================================================================
-- NUMBER GUESSING GAME
-- ============================================================================
-- This program demonstrates control structures, loops, and random numbers
-- Shows: math.random, while loops, if-then-else, input validation
-- ============================================================================

print("=== Number Guessing Game ===")
print("I'm thinking of a number between 1 and 100.")
print("You have 10 attempts to guess it.")
print("")

-- Initialize game variables
local maxAttempts = 10
local attempts = 0
local gameWon = false

-- Generate random number between 1 and 100
math.randomseed(os.time())
local secretNumber = math.random(1, 100)

while attempts < maxAttempts and not gameWon do
    attempts = attempts + 1
    io.write(string.format("Attempt %d of %d: ", attempts, maxAttempts))
    local guess = tonumber(io.read())
    
    -- Validate input
    if not guess or guess < 1 or guess > 100 then
        print("Please enter a number between 1 and 100.")
        attempts = attempts - 1  -- Don't count invalid attempts
    else
        -- Check guess
        if guess == secretNumber then
            print(string.format("Congratulations! You guessed it in %d attempts!", attempts))
            gameWon = true
        elseif guess < secretNumber then
            print("Too low! Try a higher number.")
        else
            print("Too high! Try a lower number.")
        end
        
        -- Give hint every 3 attempts
        if attempts % 3 == 0 and not gameWon then
            if secretNumber % 2 == 0 then
                print("Hint: The number is even.")
            else
                print("Hint: The number is odd.")
            end
        end
    end
    print("")
end

if not gameWon then
    print(string.format("Game Over! The number was %d", secretNumber))
end

print("Thanks for playing!")

-- ============================================================================
-- EXPECTED OUTPUT:
-- === Number Guessing Game ===
-- I'm thinking of a number between 1 and 100.
-- You have 10 attempts to guess it.
--
-- Attempt 1 of 10: 50
-- Too high! Try a lower number.
--
-- Attempt 2 of 10: 25
-- Too low! Try a higher number.
--
-- Attempt 3 of 10: 37
-- Too low! Try a higher number.
-- Hint: The number is even.
--
-- Attempt 4 of 10: 42
-- Congratulations! You guessed it in 4 attempts!
--
-- Thanks for playing!
-- ============================================================================ 