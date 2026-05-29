-- SOLUTION
local nums = {3, 1, 4, 1, 5, 9, 2, 6}
table.sort(nums)
assert(nums[1] == 1); assert(nums[#nums] == 9)
table.insert(nums, 7)
assert(nums[#nums] == 7)
table.remove(nums, 1)
assert(#nums == 8)
local words = {"the", "quick", "brown", "fox"}
local sentence = table.concat(words, " ")
assert(sentence == "the quick brown fox")
print("Table library correct!")
