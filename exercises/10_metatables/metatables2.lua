-- Exercise: metatables2
--
-- Arithmetic and string metamethods:
--   __add   (+)   __sub   (-)   __mul   (*)   __div   (/)
--   __mod   (%)   __pow   (^)   __unm   (unary -)
--   __eq    (==)  __lt    (<)   __le    (<=)
--   __tostring  -- used by tostring() and print()
--   __concat    -- used by '..'
--
-- Each metamethod receives the two operands as arguments (or one for unary).

-- I AM NOT DONE

-- A simple 2D vector type
local Vector = {}
Vector.__index = Vector

local function new_vec(x, y)
  return setmetatable({x = x, y = y}, Vector)
end

-- TODO: implement __tostring so tostring(v) returns "(x, y)"
-- e.g. tostring(new_vec(3, 4)) == "(3, 4)"
function Vector:__tostring()
  -- your code here
end

local v = new_vec(3, 4)
assert(tostring(v) == "(3, 4)", "tostring wrong: " .. tostring(v))

-- TODO: implement __add so that v1 + v2 returns a new Vector
function Vector:__add(other)
  -- your code here
end

local a = new_vec(1, 2)
local b = new_vec(3, 4)
local c = a + b
assert(c.x == 4, "c.x should be 4")
assert(c.y == 6, "c.y should be 6")

-- TODO: implement __eq so two vectors are equal when both components match
function Vector:__eq(other)
  -- your code here
end

assert(new_vec(1, 2) == new_vec(1, 2), "equal vectors should be ==")
assert(new_vec(1, 2) ~= new_vec(1, 3), "different vectors should be ~=")

print("Metatables (arithmetic) correct!")
