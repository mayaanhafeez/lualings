-- Exercise: oop1
--
-- Lua has no built-in class system, but metatables enable OOP.
-- The standard pattern:
--
--   local Animal = {}
--   Animal.__index = Animal          -- instances look up methods here
--
--   function Animal.new(name, sound)
--     local self = {name=name, sound=sound}
--     return setmetatable(self, Animal)
--   end
--
--   function Animal:speak()          -- colon syntax: implicit 'self'
--     print(self.name .. " says " .. self.sound)
--   end
--
--   local cat = Animal.new("Cat", "meow")
--   cat:speak()   -->  Cat says meow

-- I AM NOT DONE

local Stack = {}
Stack.__index = Stack

-- TODO: implement Stack.new() — returns an empty stack
function Stack.new()
  -- return a new Stack instance
end

-- TODO: implement Stack:push(value) — add value to the top
function Stack:push(value)
  -- your code here
end

-- TODO: implement Stack:pop() — remove and return the top value
--       returns nil if the stack is empty
function Stack:pop()
  -- your code here
end

-- TODO: implement Stack:peek() — return the top value without removing it
function Stack:peek()
  -- your code here
end

-- TODO: implement Stack:size() — return the number of elements
function Stack:size()
  -- your code here
end

local s = Stack.new()
assert(s:size() == 0, "new stack should be empty")
assert(s:pop()  == nil, "pop on empty stack should return nil")

s:push(10)
s:push(20)
s:push(30)

assert(s:size()  == 3,  "size should be 3")
assert(s:peek()  == 30, "peek should return 30")
assert(s:size()  == 3,  "peek should not change size")
assert(s:pop()   == 30, "pop should return 30")
assert(s:pop()   == 20, "pop should return 20")
assert(s:size()  == 1,  "size should be 1")

print("OOP / metatables correct!")
