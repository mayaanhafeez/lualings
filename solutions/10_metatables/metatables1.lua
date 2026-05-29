-- SOLUTION
local defaults = {color="red", size=10, visible=true}
local obj = setmetatable({}, {__index = defaults})
assert(obj.color=="red"); assert(obj.size==10); assert(obj.visible==true)
obj.color = "blue"
assert(obj.color=="blue"); assert(defaults.color=="red")

local computed = setmetatable({}, {
  __index = function(t, k)
    local v = k .. k
    t[k] = v
    return v
  end
})
assert(computed.hello=="hellohello"); assert(computed.lua=="lualua")
assert(rawget(computed,"hello")=="hellohello")
print("Metatables (__index) correct!")
