-- Exercise: closures2
--
-- Closures are commonly used to create stateful functions.
-- Each call to the factory returns a NEW closure with its OWN upvalues,
-- so two counters created from the same factory are independent.

-- I AM NOT DONE

-- TODO: implement 'make_counter'
-- Returns a table with two functions:
--   counter.increment()  -- increases count by 1
--   counter.get()        -- returns the current count
-- The count starts at 0.
local function make_counter()
  -- your code here
end

local c1 = make_counter()
local c2 = make_counter()

assert(c1.get() == 0, "counter should start at 0")

c1.increment()
c1.increment()
c1.increment()

assert(c1.get() == 3, "c1 should be 3 after three increments")
assert(c2.get() == 0, "c2 is independent, should still be 0")

c2.increment()
assert(c2.get() == 1, "c2 should be 1 after one increment")
assert(c1.get() == 3, "c1 should still be 3")

print("Stateful closures correct!")
