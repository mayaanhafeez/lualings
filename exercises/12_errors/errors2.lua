-- Exercise: errors2
--
-- error() can throw any value, not just strings:
--   error({code = 404, msg = "not found"})
--
-- xpcall is like pcall but accepts a message handler function:
--   local ok, result = xpcall(fn, handler, arg1, ...)
-- The handler receives the raw error value and can transform it
-- (e.g., add a stack traceback with debug.traceback).
--
-- Checking error objects:
--   if type(err) == "table" then ...

-- I AM NOT DONE

-- TODO: implement 'fetch'
-- Throws a TABLE error when status >= 400:  {status=N, message="..."}
-- Returns the body string on success (status < 400).
local function fetch(url, status, body)
  if status >= 400 then
    -- TODO: raise a table error with fields 'status' and 'message'
  end
  return body
end

-- Success case
local ok, result = pcall(fetch, "/api/data", 200, "hello")
assert(ok == true,         "200 should succeed")
assert(result == "hello",  "should return body")

-- 404 error
local ok2, err = pcall(fetch, "/missing", 404, "")
assert(ok2 == false,            "404 should fail")
assert(type(err) == "table",    "error should be a table")
assert(err.status  == 404,      "error.status should be 404")
assert(type(err.message) == "string", "error.message should be a string")

-- 500 error
local ok3, err2 = pcall(fetch, "/crash", 500, "")
assert(ok3 == false,         "500 should fail")
assert(err2.status == 500,   "error.status should be 500")

-- xpcall with a handler that annotates the error
local log = {}
local function handler(err)
  table.insert(log, "caught: " .. tostring(err.status or err))
  return err
end

local ok4 = xpcall(function() fetch("/bad", 503, "") end, handler)
assert(ok4 == false,   "xpcall should return false for 503")
assert(#log == 1,      "handler should have been called once")
assert(log[1]:find("503"), "handler should have logged 503")

print("Error objects and xpcall correct!")
