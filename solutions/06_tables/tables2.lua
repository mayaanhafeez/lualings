-- SOLUTION
local lang = {name="Lua", creator="PUC-Rio", year=1993, typing="dynamic"}
local lang_name    = lang.name
local lang_year    = lang.year
local lang_missing = lang.nonexistent
assert(lang_name == "Lua"); assert(lang_year == 1993); assert(lang_missing == nil)
local key_count = 0
for _ in pairs(lang) do key_count = key_count + 1 end
assert(key_count == 4)
lang.version = "5.5"; assert(lang.version == "5.5")
lang.typing = nil;    assert(lang.typing == nil)
print("Tables (map) correct!")
