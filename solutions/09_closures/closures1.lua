-- SOLUTION
local function make_adder(n)
  return function(x) return x + n end
end
local add3  = make_adder(3)
local add10 = make_adder(10)
assert(add3(7)==10); assert(add10(5)==15); assert(add3(0)==3)
assert(add3(1) ~= add10(1))
print("Closures correct!")
