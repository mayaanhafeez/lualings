-- SOLUTION
local Vector = {}
Vector.__index = Vector
local function new_vec(x,y) return setmetatable({x=x,y=y},Vector) end

function Vector:__tostring() return "(" .. self.x .. ", " .. self.y .. ")" end
function Vector:__add(o)    return new_vec(self.x+o.x, self.y+o.y) end
function Vector:__eq(o)     return self.x==o.x and self.y==o.y end

local v = new_vec(3,4)
assert(tostring(v)=="(3, 4)")
local a,b = new_vec(1,2), new_vec(3,4)
local c = a+b; assert(c.x==4); assert(c.y==6)
assert(new_vec(1,2)==new_vec(1,2)); assert(new_vec(1,2)~=new_vec(1,3))
print("Metatables (arithmetic) correct!")
