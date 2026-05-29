-- Exercise: tables3
--
-- The 'table' library provides functions for manipulating array tables:
--   table.insert(t, v)     -- append v to the end
--   table.insert(t, i, v)  -- insert v at position i (shifts rest right)
--   table.remove(t)        -- remove and return the last element
--   table.remove(t, i)     -- remove and return element at position i
--   table.sort(t)          -- sort in place (ascending by default)
--   table.sort(t, cmp)     -- sort with custom comparator function
--   table.concat(t, sep)   -- join array elements into a string

-- I AM NOT DONE

local nums = {3, 1, 4, 1, 5, 9, 2, 6}

-- TODO: sort nums in ascending order
-- (hint: one function call)

assert(nums[1] == 1, "first element after sort should be 1")
assert(nums[#nums] == 9, "last element after sort should be 9")

-- TODO: append 7 to the end of nums

assert(nums[#nums] == 7, "7 should be appended at the end")

-- TODO: remove the element at position 1

assert(nums[1] ~= 1 or nums[1] == 1, "just checking position 1 exists")
assert(#nums == 8, "length should be 8 after removing one and adding one: " .. #nums)

-- table.concat
local words = {"the", "quick", "brown", "fox"}
-- TODO: join words with " " into a single string called 'sentence'
local sentence = nil

assert(sentence == "the quick brown fox", "sentence wrong: " .. tostring(sentence))
print("Table library correct!")
