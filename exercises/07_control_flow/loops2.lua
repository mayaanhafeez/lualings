-- Exercise: loops2
--
-- while loop — checks condition BEFORE each iteration:
--   while condition do
--     ...
--   end
--
-- repeat-until loop — checks condition AFTER each iteration
-- (always runs at least once):
--   repeat
--     ...
--   until condition
--
-- 'break' exits the innermost loop immediately.
-- Lua has no 'continue', but you can use 'goto' (5.2+) or restructure with if.

-- I AM NOT DONE

-- Task 1: use a while loop to find the first power of 2 that exceeds 1000
local power = 1
-- TODO: multiply power by 2 until it exceeds 1000

assert(power == 1024, "first power of 2 > 1000 is 1024, got: " .. power)

-- Task 2: use repeat-until to collect digits of 12345 into a table (reversed)
-- Hint: use n % 10 to get the last digit, n // 10 to drop it
local digits = {}
local n = 12345
-- TODO: repeat extracting digits until n == 0

-- digits should be {5, 4, 3, 2, 1}
assert(#digits == 5,      "should have 5 digits")
assert(digits[1] == 5,    "digits[1] should be 5 (last digit of 12345)")
assert(digits[5] == 1,    "digits[5] should be 1 (first digit of 12345)")

print("while/repeat-until correct!")
