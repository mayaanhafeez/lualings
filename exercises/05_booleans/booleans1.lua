-- Exercise: booleans1
--
-- In Lua, ONLY 'false' and 'nil' are falsy.
-- Everything else — including 0, "", and empty tables — is TRUTHY.
-- This is different from many other languages!
--
-- Fill in each variable with true or false based on whether Lua treats
-- the value as truthy.

-- I AM NOT DONE

-- TODO: fill in 'true' or 'false' for each

local zero_is_truthy          = nil  -- is 0 truthy?
local empty_string_is_truthy  = nil  -- is "" truthy?
local empty_table_is_truthy   = nil  -- is {} truthy?
local false_is_truthy         = nil  -- is false truthy?
local nil_is_truthy           = nil  -- is nil truthy?
local negative_is_truthy      = nil  -- is -1 truthy?

local function truthy(v) if v then return true else return false end end

assert(zero_is_truthy         == truthy(0),   "0 truthy check wrong")
assert(empty_string_is_truthy == truthy(""),  "'' truthy check wrong")
assert(empty_table_is_truthy  == truthy({}),  "{} truthy check wrong")
assert(false_is_truthy        == truthy(false),"false truthy check wrong")
assert(nil_is_truthy          == truthy(nil), "nil truthy check wrong")
assert(negative_is_truthy     == truthy(-1),  "-1 truthy check wrong")

print("Boolean truthiness correct!")
