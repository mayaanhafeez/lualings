-- Exercise: numbers2
--
-- The 'math' library provides common mathematical functions.
-- Useful ones:
--   math.floor(x)     -- round down to integer
--   math.ceil(x)      -- round up to integer
--   math.sqrt(x)      -- square root
--   math.abs(x)       -- absolute value
--   math.max(a, b, ..)-- largest of its arguments
--   math.min(a, b, ..)-- smallest of its arguments
--   math.pi           -- π ≈ 3.14159...

-- I AM NOT DONE

-- TODO: call the correct math function for each variable

local floored = nil   -- math.floor of 3.9
local ceiled  = nil   -- math.ceil  of 3.1
local root    = nil   -- square root of 144
local biggest = nil   -- largest of 4, 7, 2, 9, 1

assert(floored == 3,   "math.floor(3.9) should be 3")
assert(ceiled  == 4,   "math.ceil(3.1) should be 4")
assert(root    == 12,  "math.sqrt(144) should be 12")
assert(biggest == 9,   "max of 4,7,2,9,1 should be 9")

-- math.abs
assert(math.abs(-42) == 42, "math.abs(-42) should be 42")

print("math library correct!")
