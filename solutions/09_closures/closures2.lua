-- SOLUTION
local function make_counter()
  local count = 0
  return {
    increment = function() count = count + 1 end,
    get       = function() return count end,
  }
end
local c1 = make_counter(); local c2 = make_counter()
assert(c1.get()==0)
c1.increment(); c1.increment(); c1.increment()
assert(c1.get()==3); assert(c2.get()==0)
c2.increment(); assert(c2.get()==1); assert(c1.get()==3)
print("Stateful closures correct!")
