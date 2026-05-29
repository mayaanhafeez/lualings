-- SOLUTION
local float_div = 9 / 2    -- 4.5
local floor_div = 9 // 2   -- 4
local remainder = 9 % 2    -- 1
local power     = 2 ^ 8    -- 256.0
assert(float_div == 4.5);  assert(floor_div == 4)
assert(remainder == 1);    assert(power == 256.0)
assert(math.type(floor_div) == "integer")
assert(math.type(float_div) == "float")
print("Number arithmetic correct!")
