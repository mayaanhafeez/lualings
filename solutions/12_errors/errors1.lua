-- SOLUTION
local function safe_divide(a, b)
  return pcall(function()
    if b == 0 then error("division by zero") end
    return a / b
  end)
end
local ok, result = safe_divide(10, 2)
assert(ok==true); assert(result==5)
local ok2, msg = safe_divide(10, 0)
assert(ok2==false); assert(type(msg)=="string"); assert(msg:find("zero"))
local ok3, err = pcall(function() local t=nil; return t.x end)
assert(ok3==false); assert(type(err)=="string")
print("Error handling (pcall) correct!")
