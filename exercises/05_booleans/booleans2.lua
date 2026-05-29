-- Exercise: booleans2
--
-- 'and' and 'or' don't return true/false — they return one of their operands.
--   a and b   returns 'a' if a is falsy, otherwise returns 'b'
--   a or  b   returns 'a' if a is truthy, otherwise returns 'b'
--
-- This enables a common Lua idiom for default values:
--   local x = value or "default"   -- use "default" if value is falsy
--
-- And a ternary-like pattern:
--   local x = condition and "yes" or "no"

-- I AM NOT DONE

-- TODO: predict what each expression evaluates to and assign it
local r1 = nil   -- 1 and 2
local r2 = nil   -- false and "never"
local r3 = nil   -- nil or "fallback"
local r4 = nil   -- false or 42
local r5 = nil   -- 1 or "not reached"

assert(r1 == 2,          "1 and 2 should be 2")
assert(r2 == false,      "false and 'never' should be false")
assert(r3 == "fallback", "nil or 'fallback' should be 'fallback'")
assert(r4 == 42,         "false or 42 should be 42")
assert(r5 == 1,          "1 or 'not reached' should be 1")

-- Default value idiom
local user_input = nil
local value = user_input or "default"
assert(value == "default", "default idiom broken")

print("Boolean operators correct!")
