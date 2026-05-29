-- Exercise: closures1
--
-- A closure is a function that "closes over" variables from its enclosing
-- scope. Those captured variables are called upvalues.
--
-- The inner function can READ and WRITE its upvalues even after the outer
-- function has returned.
--
-- local function outer()
--   local x = 10         -- upvalue for inner
--   local function inner()
--     return x           -- reads upvalue
--   end
--   return inner
-- end

-- I AM NOT DONE

-- TODO: implement 'make_adder'
-- Returns a function that adds 'n' to its argument.
-- Example: local add5 = make_adder(5); add5(3) == 8
local function make_adder(n)
  -- return a closure here
end

local add3  = make_adder(3)
local add10 = make_adder(10)

assert(add3(7)   == 10, "add3(7) should be 10")
assert(add10(5)  == 15, "add10(5) should be 15")
assert(add3(0)   == 3,  "add3(0) should be 3")

-- Each call to make_adder creates an independent closure
assert(add3(1) ~= add10(1), "add3 and add10 should behave independently")

print("Closures correct!")
