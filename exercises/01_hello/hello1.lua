-- Exercise: hello1
--
-- Welcome to lualings!
--
-- In Lua, 'print' outputs a value followed by a newline.
-- Strings can be written with double quotes "..." or single quotes '...'.
--
-- Your task: make this program print exactly:
--   Hello, World!

-- I AM NOT DONE

-- Fix the string argument so it prints the right thing.
local msg = "Goodbye, World!"  -- change "Goodbye, World!" to "Hello, World!"

assert(msg == "Hello, World!", "msg should be 'Hello, World!' but got: " .. msg)
print(msg)
