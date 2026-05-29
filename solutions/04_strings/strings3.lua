-- SOLUTION
local date = "2024-07-04"
local year, month, day = date:match("(%d%d%d%d)-(%d%d)-(%d%d)")
assert(year == "2024"); assert(month == "07"); assert(day == "04")
local redacted = date:gsub("%d", "#")
assert(redacted == "####-##-##")
assert(date:find("07") ~= nil)
print("String patterns correct!")
