-- SOLUTION
local function counter_body()
  coroutine.yield(1)
  coroutine.yield(2)
  coroutine.yield(3)
end
local co = coroutine.create(counter_body)
local ok1,v1=coroutine.resume(co); local ok2,v2=coroutine.resume(co)
local ok3,v3=coroutine.resume(co)
assert(ok1 and v1==1); assert(ok2 and v2==2); assert(ok3 and v3==3)
local ok4 = coroutine.resume(co); assert(ok4)
assert(coroutine.status(co)=="dead")
local ok5 = coroutine.resume(co); assert(ok5==false)
print("Coroutines (basic) correct!")
