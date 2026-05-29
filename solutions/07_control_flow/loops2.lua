-- SOLUTION
local power = 1
while power <= 1000 do power = power * 2 end
assert(power == 1024)

local digits = {}
local n = 12345
repeat
  table.insert(digits, n % 10)
  n = n // 10
until n == 0
assert(#digits == 5); assert(digits[1] == 5); assert(digits[5] == 1)
print("while/repeat-until correct!")
