-- Exercise: coroutines1
--
-- Coroutines are cooperative threads. Key functions:
--   coroutine.create(fn)   -- creates a coroutine (doesn't run yet)
--   coroutine.resume(co)   -- runs it until the next yield (or finish)
--                          -- returns: true, yielded_values...
--                          --       or false, error_message
--   coroutine.yield(vals)  -- pauses and sends values back to resume
--   coroutine.status(co)   -- "suspended", "running", "dead", "normal"
--
-- Think of it like a function you can pause and continue.

-- I AM NOT DONE

-- Task 1: complete the coroutine so it yields 1, 2, 3 in sequence
local function counter_body()
  -- TODO: yield the values 1, 2, 3 (three separate yields)
end

local co = coroutine.create(counter_body)

local ok1, v1 = coroutine.resume(co)
local ok2, v2 = coroutine.resume(co)
local ok3, v3 = coroutine.resume(co)

assert(ok1 and v1 == 1, "first resume should yield 1, got: " .. tostring(v1))
assert(ok2 and v2 == 2, "second resume should yield 2, got: " .. tostring(v2))
assert(ok3 and v3 == 3, "third resume should yield 3, got: " .. tostring(v3))

-- After yielding 3, one more resume lets the function finish
local ok4, v4 = coroutine.resume(co)
assert(ok4,                           "fourth resume should succeed (function ends)")
assert(coroutine.status(co) == "dead","coroutine should be dead after finishing")

-- Resuming a dead coroutine is an error
local ok5 = coroutine.resume(co)
assert(ok5 == false, "resuming a dead coroutine should return false")

print("Coroutines (basic) correct!")
