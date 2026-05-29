-- SOLUTION
local scores = {42, 17, 93, 56, 78}
local max_score = 0
for _, v in ipairs(scores) do
  if v > max_score then max_score = v end
end
assert(max_score == 93)

local config = {host="localhost", port=8080, debug=true}
local keys_found = {}
for k in pairs(config) do table.insert(keys_found, k) end
table.sort(keys_found)
assert(#keys_found == 3); assert(keys_found[1] == "debug"); assert(keys_found[3] == "port")

local sparse = {10, 20, nil, 40}
local ipairs_count = 0
for _ in ipairs(sparse) do ipairs_count = ipairs_count + 1 end
local expected_count = 2  -- ipairs stops at the nil
assert(expected_count == ipairs_count)
print("Generic for loops correct!")
