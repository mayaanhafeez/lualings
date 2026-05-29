-- SOLUTION
local r1 = 1 and 2          -- 2
local r2 = false and "never" -- false
local r3 = nil or "fallback" -- "fallback"
local r4 = false or 42       -- 42
local r5 = 1 or "not reached"-- 1
assert(r1 == 2);         assert(r2 == false)
assert(r3 == "fallback"); assert(r4 == 42); assert(r5 == 1)
local user_input = nil
local value = user_input or "default"
assert(value == "default")
print("Boolean operators correct!")
