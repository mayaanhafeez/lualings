-- SOLUTION
local greeting = "Hello"
local name     = "Lua"
local message  = greeting .. ", " .. name .. "!"
print(message)
assert(type(message) == "string")
assert(message == "Hello, Lua!")
print("Great, concatenation works!")
