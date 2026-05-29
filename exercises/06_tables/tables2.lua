-- Exercise: tables2
--
-- Tables also work as key-value maps (dictionaries):
--   local t = {name = "Lua", year = 1993}
--   t.name    == "Lua"    -- dot syntax for string keys
--   t["year"] == 1993     -- bracket syntax (same thing)
--   t.missing == nil      -- accessing a missing key returns nil (no error)
--
-- pairs(t) iterates ALL key-value pairs (order is not guaranteed).

-- I AM NOT DONE

local lang = {
  name    = "Lua",
  creator = "PUC-Rio",
  year    = 1993,
  typing  = "dynamic",
}

-- TODO: access the correct fields
local lang_name    = nil   -- the name of the language
local lang_year    = nil   -- the year it was created
local lang_missing = nil   -- a key that doesn't exist in the table

assert(lang_name    == "Lua",     "lang_name wrong")
assert(lang_year    == 1993,      "lang_year wrong")
assert(lang_missing == nil,       "missing key should return nil")

-- pairs: count how many keys the table has
local key_count = 0
-- TODO: use pairs(lang) to count all keys

assert(key_count == 4, "lang has 4 keys, got: " .. key_count)

-- Setting a new key
lang.version = "5.5"
assert(lang.version == "5.5", "new key not set correctly")

-- Deleting a key (set to nil)
lang.typing = nil
assert(lang.typing == nil, "key should be deleted by setting to nil")

print("Tables (map) correct!")
