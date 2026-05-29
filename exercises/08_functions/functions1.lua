-- Exercise: functions1
--
-- Functions in Lua:
--   -- Named function (actually syntactic sugar for local f = function(...))
--   local function add(a, b)
--     return a + b
--   end
--
--   -- Anonymous function stored in a variable
--   local double = function(x) return x * 2 end
--
-- Calling with wrong number of args is NOT an error — extra args are
-- discarded, missing ones become nil.

-- I AM NOT DONE

-- TODO: implement the 'clamp' function
-- clamp(value, min, max) returns value clamped to the [min, max] range.
-- If value < min, return min.
-- If value > max, return max.
-- Otherwise return value.
local function clamp(value, lo, hi)
  -- your code here
end

assert(clamp(5,  1, 10) == 5,  "5 in [1,10] should stay 5")
assert(clamp(0,  1, 10) == 1,  "0 below [1,10] should clamp to 1")
assert(clamp(15, 1, 10) == 10, "15 above [1,10] should clamp to 10")
assert(clamp(1,  1, 10) == 1,  "boundary 1 should return 1")
assert(clamp(10, 1, 10) == 10, "boundary 10 should return 10")

print("Functions correct!")
