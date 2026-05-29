-- SOLUTION
local zero_is_truthy         = true   -- 0 IS truthy in Lua!
local empty_string_is_truthy = true   -- "" IS truthy in Lua!
local empty_table_is_truthy  = true   -- {} IS truthy
local false_is_truthy        = false  -- false is falsy
local nil_is_truthy          = false  -- nil is falsy
local negative_is_truthy     = true   -- -1 IS truthy
local function truthy(v) if v then return true else return false end end
assert(zero_is_truthy         == truthy(0))
assert(empty_string_is_truthy == truthy(""))
assert(empty_table_is_truthy  == truthy({}))
assert(false_is_truthy        == truthy(false))
assert(nil_is_truthy          == truthy(nil))
assert(negative_is_truthy     == truthy(-1))
print("Boolean truthiness correct!")
