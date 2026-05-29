-- Exercise: variables2
--
-- Lua supports multiple assignment in a single line:
--   a, b = 1, 2
--
-- This makes swapping two variables elegant — no temporary variable needed:
--   a, b = b, a
--
-- Your task: swap x and y using a single multiple-assignment line.

-- I AM NOT DONE

local x = 10
local y = 25

print("Before: x=" .. x .. ", y=" .. y)

-- TODO: swap x and y in ONE line (no temp variable)

print("After:  x=" .. x .. ", y=" .. y)

assert(x == 25, "x should be 25 after the swap")
assert(y == 10, "y should be 10 after the swap")
print("Swap complete!")
