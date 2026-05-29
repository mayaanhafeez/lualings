-- SOLUTION
local lang    = "Lua"
local version = "5.5"
local full = lang .. " " .. version
local len  = #full
print(full .. " has " .. len .. " characters")
assert(full == "Lua 5.5"); assert(len == 7)
print("String basics correct!")
