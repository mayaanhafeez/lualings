-- Exercise: strings2
--
-- The string library provides useful methods. You can call them as:
--   string.upper(s)     or    s:upper()      -- uppercase
--   string.lower(s)     or    s:lower()      -- lowercase
--   string.rep(s, n)    or    s:rep(n)       -- repeat s n times
--   string.sub(s, i, j) or    s:sub(i, j)   -- substring (1-indexed, inclusive)
--   string.reverse(s)   or    s:reverse()   -- reverse
--   string.len(s)       or    s:len()       -- same as #s
--
-- Note: string indices are 1-based. Negative indices count from the end:
--   s:sub(-3) is the last 3 characters.

-- I AM NOT DONE

local s = "Hello, Lua!"

-- TODO: fill in each result using string methods

local upper   = nil   -- "Hello, Lua!" fully uppercased
local first5  = nil   -- first 5 characters: "Hello"
local last4   = nil   -- last 4 characters: "Lua!"
local rev     = nil   -- "Hello, Lua!" reversed

assert(upper  == "HELLO, LUA!", "upper wrong: " .. tostring(upper))
assert(first5 == "Hello",       "first5 wrong: " .. tostring(first5))
assert(last4  == "Lua!",        "last4 wrong: "  .. tostring(last4))
assert(rev    == "!auL ,olleH", "rev wrong: "    .. tostring(rev))

-- rep
assert(("ab"):rep(3) == "ababab", "rep(3) should produce 'ababab'")

print("String methods correct!")
