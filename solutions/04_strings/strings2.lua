-- SOLUTION
local s = "Hello, Lua!"
local upper  = s:upper()
local first5 = s:sub(1, 5)
local last4  = s:sub(-4)
local rev    = s:reverse()
assert(upper  == "HELLO, LUA!")
assert(first5 == "Hello")
assert(last4  == "Lua!")
assert(rev    == "!auL ,olleH")
assert(("ab"):rep(3) == "ababab")
print("String methods correct!")
