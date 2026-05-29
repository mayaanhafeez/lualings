-- Exercise: errors1
--
-- Lua error handling uses pcall (protected call):
--   local ok, result = pcall(fn, arg1, arg2, ...)
--
--   ok     == true  and result == return value, on success
--   ok     == false and result == error message, on failure
--
-- Raise an error with:
--   error("something went wrong")
--   error("something went wrong", 2)  -- level 2 blames the caller

-- I AM NOT DONE

-- TODO: implement 'safe_divide'
-- Returns ok=true, result=quotient on success.
-- Returns ok=false, result=error_message when divisor is 0.
-- Use pcall internally.
local function safe_divide(a, b)
  -- your code here
end

local ok, result = safe_divide(10, 2)
assert(ok == true,  "10/2 should succeed")
assert(result == 5, "10/2 should be 5")

local ok2, msg = safe_divide(10, 0)
assert(ok2 == false,             "division by zero should fail")
assert(type(msg) == "string",    "error message should be a string")
assert(msg:find("zero") ~= nil,  "error message should mention 'zero'")

-- pcall catches ALL errors, including ones from the runtime
local ok3, err = pcall(function()
  local t = nil
  return t.x  -- indexing nil is a runtime error
end)
assert(ok3 == false, "indexing nil should be caught by pcall")
assert(type(err) == "string", "runtime error message should be a string")

print("Error handling (pcall) correct!")
