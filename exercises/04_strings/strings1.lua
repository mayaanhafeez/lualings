-- Exercise: strings1
--
-- String essentials:
--   '..'  concatenates two strings (or numbers — they get coerced)
--   '#s'  returns the byte-length of string s
--
-- Note: Lua strings are byte arrays. # counts bytes, not Unicode code points.
--
-- Expected output:
--   Lua 5.5 has 6 characters

-- I AM NOT DONE

local lang    = "Lua"
local version = "5.5"

-- TODO: build "Lua 5.5" using lang, version, and '..'
local full = nil

-- TODO: get the length of 'full' using '#'
local len = nil

print(full .. " has " .. len .. " characters")

assert(full == "Lua 5.5",  "full should be 'Lua 5.5'")
assert(len  == 7,          "len should be 7 (7 bytes)")
assert(len  == #full,      "len should equal #full")
print("String basics correct!")
