-- SOLUTION
local x = 10
local y = 25
print("Before: x=" .. x .. ", y=" .. y)
x, y = y, x
print("After:  x=" .. x .. ", y=" .. y)
assert(x == 25 and y == 10)
print("Swap complete!")
