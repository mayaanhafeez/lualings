-- Exercise: metatables1
--
-- Metatables let you customise how tables behave.
-- Attach a metatable with: setmetatable(t, mt)
--
-- Key metamethods:
--   __index    -- called when t[key] is nil; can be a table or function
--   __newindex -- called when setting a key that doesn't exist yet
--   __len      -- called by the '#' operator
--
-- When __index is a TABLE, Lua looks up the key in that table.
-- This is the foundation of Lua's inheritance / OOP model.

-- I AM NOT DONE

-- Task 1: provide default values via __index
local defaults = {color = "red", size = 10, visible = true}
local obj = {}
-- TODO: attach a metatable so that obj.color, obj.size, obj.visible
--       fall back to 'defaults' when the key is absent in obj.

assert(obj.color   == "red",  "should fall back to defaults.color")
assert(obj.size    == 10,     "should fall back to defaults.size")
assert(obj.visible == true,   "should fall back to defaults.visible")

-- Setting a key on obj should NOT affect defaults
obj.color = "blue"
assert(obj.color      == "blue", "obj.color should now be 'blue'")
assert(defaults.color == "red",  "defaults.color should be unchanged")

-- Task 2: __index as a function to compute missing keys on the fly
local computed = setmetatable({}, {
  __index = function(t, k)
    -- TODO: return k repeated twice (e.g., "hi" => "hihi")
    --       and store the result in t[k] (memoize it)
  end
})

assert(computed.hello == "hellohello", "computed.hello should be 'hellohello'")
assert(computed.lua   == "lualua",     "computed.lua should be 'lualua'")
-- After first access it should be cached (stored in the table itself)
assert(rawget(computed, "hello") == "hellohello", "should be memoized")

print("Metatables (__index) correct!")
