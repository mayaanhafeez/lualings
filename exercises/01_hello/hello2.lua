-- Exercise: hello2
--
-- Lua uses the '..' operator to concatenate (join) strings.
-- Example:
--   "Hello" .. ", " .. "World!"  -->  "Hello, World!"
--
-- Your task: use '..' to build the greeting and make both assertions pass.

-- I AM NOT DONE

local greeting = "Hello"
local name     = "Lua"

-- TODO: build a string like "Hello, Lua!" using greeting, name, and '..'
local message = nil

print(message)

assert(type(message) == "string", "message must be a string")
assert(message == "Hello, Lua!", "expected 'Hello, Lua!' but got: " .. tostring(message))
print("Great, concatenation works!")
