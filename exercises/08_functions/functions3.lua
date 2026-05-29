-- Exercise: functions3
--
-- Variadic functions accept any number of arguments with '...':
--   local function sum(...)
--     local args = {...}   -- pack into a table
--     ...
--   end
--
-- Useful tools for varargs:
--   select("#", ...)     -- count of arguments
--   select(n, ...)       -- arguments from position n onwards
--   table.pack(...)      -- table with args and .n = count
--   table.unpack(t)      -- spread table as multiple return values

-- I AM NOT DONE

-- TODO: implement 'sum' — accepts any number of numbers and returns their total
local function sum(...)
  -- your code here
end

assert(sum(1, 2, 3)          == 6,  "sum(1,2,3) should be 6")
assert(sum(10, 20, 30, 40)   == 100,"sum(10,20,30,40) should be 100")
assert(sum()                 == 0,  "sum() should be 0")

-- TODO: implement 'first' — returns only the first argument (ignores the rest)
local function first(...)
  -- your code here
end

assert(first(99, 2, 3) == 99,  "first(99,2,3) should be 99")
assert(first("a","b")  == "a", "first('a','b') should be 'a'")

-- table.unpack: spreads a table as multiple args
local nums = {10, 20, 30}
assert(sum(table.unpack(nums)) == 60, "unpack into sum should give 60")

print("Variadic functions correct!")
