-- Exercise: loops3
--
-- Generic for loops use iterator functions.
-- Two standard iterators:
--   ipairs(t)  -- iterates array part in order: index, value (stops at nil)
--   pairs(t)   -- iterates ALL key-value pairs (unordered)
--
-- Syntax:
--   for i, v in ipairs(t) do ... end
--   for k, v in pairs(t)  do ... end
--
-- If you only need the value: use _ for the key
--   for _, v in ipairs(t) do ... end

-- I AM NOT DONE

local scores = {42, 17, 93, 56, 78}

-- Task 1: use ipairs to find the maximum score
local max_score = 0
-- TODO: iterate with ipairs and track the maximum

assert(max_score == 93, "max score should be 93, got: " .. max_score)

-- Task 2: use pairs to build a "key=value" list from this map table
local config = {host = "localhost", port = 8080, debug = true}

local keys_found = {}
for k, v in pairs(config) do
  -- TODO: insert k into keys_found
end

table.sort(keys_found)
assert(#keys_found == 3, "should find 3 keys")
assert(keys_found[1] == "debug", "first key (sorted) should be 'debug'")
assert(keys_found[3] == "port",  "third key (sorted) should be 'port'")

-- Task 3: ipairs stops at the first nil — verify this behaviour
local sparse = {10, 20, nil, 40}
local ipairs_count = 0
for _ in ipairs(sparse) do ipairs_count = ipairs_count + 1 end

-- TODO: what does ipairs_count equal? (how many items does ipairs visit?)
local expected_count = nil

assert(expected_count == ipairs_count,
  "ipairs stops at nil; count was: " .. ipairs_count)

print("Generic for loops correct!")
