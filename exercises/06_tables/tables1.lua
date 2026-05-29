-- Exercise: tables1
--
-- Tables are Lua's only data structure — they serve as both arrays and maps.
-- As an array:
--   local t = {10, 20, 30}  -- keys are 1, 2, 3 (1-indexed!)
--   t[1]  == 10
--   #t    == 3              -- length of the array part
--
-- ipairs(t) iterates the array part in order, stopping at the first nil.

-- I AM NOT DONE

local fruits = {"apple", "banana", "cherry", "date"}

-- TODO: fix each variable to hold the correct value

local first  = nil   -- first element
local last   = nil   -- last element
local count  = nil   -- number of elements using '#'

assert(first == "apple",  "first should be 'apple'")
assert(last  == "date",   "last should be 'date'")
assert(count == 4,        "count should be 4")

-- ipairs loop: build a comma-separated string of all fruits
local result = ""
-- TODO: use ipairs to iterate fruits and build result = "apple,banana,cherry,date"

assert(result == "apple,banana,cherry,date",
  "result wrong: " .. tostring(result))

print("Tables (array) correct!")
