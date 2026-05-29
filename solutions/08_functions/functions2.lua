-- SOLUTION
local function stats(t)
  local mn, mx, sum = t[1], t[1], 0
  for _, v in ipairs(t) do
    if v < mn then mn = v end
    if v > mx then mx = v end
    sum = sum + v
  end
  return mn, mx, sum
end
local lo, hi, total = stats({4,1,7,2,9,3})
assert(lo==1); assert(hi==9); assert(total==26)
local s = "hello, world"
local sp, ep = s:find("world")
assert(sp==8); assert(ep==12)
print("Multiple return values correct!")
