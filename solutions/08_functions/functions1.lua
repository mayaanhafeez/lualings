-- SOLUTION
local function clamp(value, lo, hi)
  if value < lo then return lo
  elseif value > hi then return hi
  else return value end
end
assert(clamp(5,1,10)==5); assert(clamp(0,1,10)==1); assert(clamp(15,1,10)==10)
assert(clamp(1,1,10)==1); assert(clamp(10,1,10)==10)
print("Functions correct!")
