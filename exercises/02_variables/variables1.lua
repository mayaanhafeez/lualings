-- Exercise: variables1
--
-- In Lua, variables are GLOBAL by default — they live in the global table _G.
-- The 'local' keyword creates a variable scoped to the current block.
-- Best practice: ALWAYS use 'local' unless you need a deliberate global.
--
-- The code below crashes because 'name' is never defined in this scope.
-- Fix it by adding one line that declares 'name' as a local variable.
--
-- Expected output:
--   Hello, Lua learner!

-- I AM NOT DONE

-- TODO: declare a local variable 'name' with value "Lua learner"

print("Hello, " .. name .. "!")
assert(name == "Lua learner")
print("Local variables work!")
