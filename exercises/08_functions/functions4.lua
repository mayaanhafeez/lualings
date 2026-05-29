-- Exercise: functions4
--
-- Functions in Lua are first-class values: you can store them in
-- variables, pass them as arguments, and return them from functions.
--
-- This enables higher-order functions like map, filter, and reduce.

-- I AM NOT DONE

-- TODO: implement 'map' — applies a function to each element of a table
-- and returns a new table of results.
local function map(t, fn)
  -- your code here
end

local doubled = map({1, 2, 3, 4}, function(x) return x * 2 end)
assert(doubled[1] == 2,  "doubled[1] should be 2")
assert(doubled[4] == 8,  "doubled[4] should be 8")
assert(#doubled   == 4,  "doubled should have 4 elements")

-- TODO: implement 'filter' — returns a new table with only elements
-- where fn(element) returns true.
local function filter(t, fn)
  -- your code here
end

local evens = filter({1, 2, 3, 4, 5, 6}, function(x) return x % 2 == 0 end)
assert(#evens     == 3, "should have 3 even numbers")
assert(evens[1]   == 2, "first even should be 2")
assert(evens[3]   == 6, "last even should be 6")

print("First-class functions correct!")
