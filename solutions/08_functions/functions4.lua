-- SOLUTION
local function map(t, fn)
  local result = {}
  for i, v in ipairs(t) do result[i] = fn(v) end
  return result
end
local doubled = map({1,2,3,4}, function(x) return x*2 end)
assert(doubled[1]==2); assert(doubled[4]==8); assert(#doubled==4)

local function filter(t, fn)
  local result = {}
  for _, v in ipairs(t) do
    if fn(v) then table.insert(result, v) end
  end
  return result
end
local evens = filter({1,2,3,4,5,6}, function(x) return x%2==0 end)
assert(#evens==3); assert(evens[1]==2); assert(evens[3]==6)
print("First-class functions correct!")
