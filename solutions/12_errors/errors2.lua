-- SOLUTION
local function fetch(url, status, body)
  if status >= 400 then
    error({status=status, message="HTTP error "..status.." for "..url})
  end
  return body
end
local ok, result = pcall(fetch, "/api/data", 200, "hello")
assert(ok==true); assert(result=="hello")
local ok2, err = pcall(fetch, "/missing", 404, "")
assert(ok2==false); assert(type(err)=="table"); assert(err.status==404)
local ok3, err2 = pcall(fetch, "/crash", 500, "")
assert(ok3==false); assert(err2.status==500)
local log = {}
local function handler(e) table.insert(log,"caught: "..tostring(e.status or e)); return e end
local ok4 = xpcall(function() fetch("/bad",503,"") end, handler)
assert(ok4==false); assert(#log==1); assert(log[1]:find("503"))
print("Error objects and xpcall correct!")
