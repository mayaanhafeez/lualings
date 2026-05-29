-- SOLUTION
local a = 42;  local b = 3.14; local c = "hello"
local d = true; local e = nil;  local f = {};  local g = print
local type_a = "number";   local type_b = "number"
local type_c = "string";   local type_d = "boolean"
local type_e = "nil";      local type_f = "table"
local type_g = "function"
assert(type_a == type(a)); assert(type_b == type(b))
assert(type_c == type(c)); assert(type_d == type(d))
assert(type_e == type(e)); assert(type_f == type(f))
assert(type_g == type(g))
print("All types correct!")
