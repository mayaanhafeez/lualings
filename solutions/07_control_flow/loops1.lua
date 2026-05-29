-- SOLUTION
local sum = 0
for i = 1, 100 do sum = sum + i end
assert(sum == 5050)

local evens = {}
for i = 2, 20, 2 do table.insert(evens, i) end
assert(#evens == 10); assert(evens[1] == 2); assert(evens[10] == 20)

local countdown = ""
for i = 5, 1, -1 do countdown = countdown .. i .. " " end
assert(countdown == "5 4 3 2 1 ")
print("Numeric for loops correct!")
