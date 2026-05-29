-- Exercise: loops1
--
-- Numeric for loop:
--   for i = start, stop [, step] do
--     ...
--   end
--
-- The loop variable 'i' is local to the loop body.
-- 'step' defaults to 1. Use a negative step to count down.
-- The loop is inclusive: both start and stop are visited.
--
-- Examples:
--   for i = 1, 5 do          -- 1, 2, 3, 4, 5
--   for i = 0, 10, 2 do      -- 0, 2, 4, 6, 8, 10
--   for i = 5, 1, -1 do      -- 5, 4, 3, 2, 1

-- I AM NOT DONE

-- Task 1: sum all integers from 1 to 100
local sum = 0
-- TODO: use a numeric for loop to compute sum

assert(sum == 5050, "sum of 1..100 should be 5050, got: " .. sum)

-- Task 2: collect even numbers from 2 to 20 into a table
local evens = {}
-- TODO: use a for loop with step 2 to populate 'evens'

assert(#evens == 10,   "should have 10 even numbers")
assert(evens[1] == 2,  "first even should be 2")
assert(evens[10] == 20,"last even should be 20")

-- Task 3: countdown from 5 to 1, building the string "5 4 3 2 1 "
local countdown = ""
-- TODO: use a for loop with a negative step

assert(countdown == "5 4 3 2 1 ", "countdown wrong: '" .. countdown .. "'")

print("Numeric for loops correct!")
