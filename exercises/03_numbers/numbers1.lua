-- Exercise: numbers1
--
-- Lua has two kinds of numbers: integers and floats.
-- Arithmetic operators:
--   +  -  *  /   -- / always returns a float
--   //            -- floor division (integer result)
--   %             -- modulo (remainder)
--   ^             -- exponentiation
--
-- Examples:
--   7 / 2   == 3.5
--   7 // 2  == 3
--   7 % 2   == 1
--   2 ^ 10  == 1024.0

-- I AM NOT DONE

-- TODO: fill in the right values

local float_div  = nil  -- result of 9 / 2
local floor_div  = nil  -- result of 9 // 2
local remainder  = nil  -- result of 9 % 2
local power      = nil  -- result of 2 ^ 8

assert(float_div  == 4.5,   "9 / 2 should be 4.5")
assert(floor_div  == 4,     "9 // 2 should be 4")
assert(remainder  == 1,     "9 % 2 should be 1")
assert(power      == 256.0, "2 ^ 8 should be 256.0")

-- Integer vs float check
assert(math.type(floor_div) == "integer", "// produces an integer")
assert(math.type(float_div)  == "float",  "/ produces a float")

print("Number arithmetic correct!")
