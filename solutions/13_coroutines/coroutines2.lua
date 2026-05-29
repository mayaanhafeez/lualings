-- SOLUTION
local function multiplier_body()
  while true do
    local n = coroutine.yield()
    if n == 0 then break end
    coroutine.yield(n * 2)
  end
end
local co = coroutine.create(multiplier_body)
coroutine.resume(co)
local _,r1 = coroutine.resume(co, 5)
assert(r1==10)
coroutine.resume(co)
local _,r2 = coroutine.resume(co, 7)
assert(r2==14)
coroutine.resume(co)
coroutine.resume(co, 0)
assert(coroutine.status(co)=="dead")
print("Bidirectional coroutines correct!")
