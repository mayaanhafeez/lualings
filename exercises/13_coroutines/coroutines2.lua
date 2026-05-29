-- Exercise: coroutines2
--
-- Values can flow in BOTH directions through a coroutine:
--
--   coroutine.resume(co, sent_value)
--     --> the 'sent_value' becomes the RETURN VALUE of the yield that
--         paused the coroutine last time
--
--   coroutine.yield(produced_value)
--     --> 'produced_value' becomes the second return value of resume
--
-- This lets you build bidirectional pipelines: the caller sends
-- a request and the coroutine replies.

-- I AM NOT DONE

-- A coroutine that acts as a simple echo-multiplier:
-- Each resume sends a number; the coroutine yields that number doubled.
-- It keeps going until it receives 0, then it ends.
local function multiplier_body()
  while true do
    -- TODO: receive a number via yield, double it, yield the result
    -- Hint: local n = coroutine.yield(...)
    --       if n == 0 then break end
    --       coroutine.yield(n * 2)
    break  -- remove this line when you implement the loop
  end
end

local co = coroutine.create(multiplier_body)

-- First resume starts the coroutine (it runs until the first yield)
coroutine.resume(co)

-- Now send values and collect doubled results
local _, r1 = coroutine.resume(co, 5)
assert(r1 == 10, "5 * 2 should be 10, got: " .. tostring(r1))

coroutine.resume(co)  -- advance to next yield-waiting-for-input
local _, r2 = coroutine.resume(co, 7)
assert(r2 == 14, "7 * 2 should be 14, got: " .. tostring(r2))

coroutine.resume(co)  -- advance
coroutine.resume(co, 0)  -- send 0 to terminate

assert(coroutine.status(co) == "dead", "coroutine should be dead after receiving 0")

print("Bidirectional coroutines correct!")
