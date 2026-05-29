-- SOLUTION
local function sum(...)
  local total = 0
  for _, v in ipairs({...}) do total = total + v end
  return total
end
assert(sum(1,2,3)==6); assert(sum(10,20,30,40)==100); assert(sum()==0)

local function first(...) return (...) end
assert(first(99,2,3)==99); assert(first("a","b")=="a")

local nums = {10,20,30}
assert(sum(table.unpack(nums))==60)
print("Variadic functions correct!")
