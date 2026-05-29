-- Exercise: variables3
--
-- The type() function returns a string describing a value's type.
-- Possible type strings: "nil", "boolean", "number", "string",
--                        "table", "function", "thread", "userdata"
--
-- Note: unlike many languages, unassigned variables in Lua are nil,
-- not an error. Nil is also the only type with a single value.
--
-- Fill in each type string so all assertions pass.

-- I AM NOT DONE

local a = 42
local b = 3.14
local c = "hello"
local d = true
local e = nil
local f = {}
local g = print  -- functions are first-class values!

-- TODO: replace each "" with the correct type string
local type_a = ""
local type_b = ""
local type_c = ""
local type_d = ""
local type_e = ""
local type_f = ""
local type_g = ""

assert(type_a == type(a), "wrong type for 42, got: "    .. type_a)
assert(type_b == type(b), "wrong type for 3.14, got: "  .. type_b)
assert(type_c == type(c), "wrong type for 'hello', got: ".. type_c)
assert(type_d == type(d), "wrong type for true, got: "  .. type_d)
assert(type_e == type(e), "wrong type for nil, got: "   .. type_e)
assert(type_f == type(f), "wrong type for {}, got: "    .. type_f)
assert(type_g == type(g), "wrong type for print, got: " .. type_g)
print("All types correct!")
