-- SOLUTION
local floored = math.floor(3.9)       -- 3
local ceiled  = math.ceil(3.1)        -- 4
local root    = math.sqrt(144)        -- 12
local biggest = math.max(4, 7, 2, 9, 1)  -- 9
assert(floored == 3); assert(ceiled == 4)
assert(root == 12);   assert(biggest == 9)
assert(math.abs(-42) == 42)
print("math library correct!")
