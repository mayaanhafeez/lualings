-- SOLUTION
local Stack = {}
Stack.__index = Stack
function Stack.new()  return setmetatable({_data={}}, Stack) end
function Stack:push(v)  table.insert(self._data, v) end
function Stack:pop()    return table.remove(self._data) end
function Stack:peek()   return self._data[#self._data] end
function Stack:size()   return #self._data end

local s = Stack.new()
assert(s:size()==0); assert(s:pop()==nil)
s:push(10); s:push(20); s:push(30)
assert(s:size()==3); assert(s:peek()==30); assert(s:size()==3)
assert(s:pop()==30); assert(s:pop()==20); assert(s:size()==1)
print("OOP / metatables correct!")
