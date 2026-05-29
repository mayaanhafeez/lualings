-- Exercise: functions2
--
-- Lua functions can return multiple values:
--   local function minmax(t)
--     return min, max
--   end
--   local lo, hi = minmax(t)
--
-- Extra return values are discarded if not captured.
-- Missing return values become nil.
--
-- This is used throughout the standard library — e.g.:
--   string.find returns start, end
--   os.time, io.open return result, error

-- I AM NOT DONE

-- TODO: implement 'stats' — returns min, max, and sum of a table
local function stats(t)
  -- return min, max, sum
end

local lo, hi, total = stats({4, 1, 7, 2, 9, 3})

assert(lo    == 1,  "min should be 1, got: "  .. tostring(lo))
assert(hi    == 9,  "max should be 9, got: "  .. tostring(hi))
assert(total == 26, "sum should be 26, got: " .. tostring(total))

-- Multiple returns with string.find
local s = "hello, world"
local start_pos, end_pos = s:find("world")
assert(start_pos == 8, "world starts at 8")
assert(end_pos   == 12,"world ends at 12")

print("Multiple return values correct!")
