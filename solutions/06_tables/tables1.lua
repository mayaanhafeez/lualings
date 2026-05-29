-- SOLUTION
local fruits = {"apple", "banana", "cherry", "date"}
local first = fruits[1]
local last  = fruits[#fruits]
local count = #fruits
assert(first == "apple"); assert(last == "date"); assert(count == 4)
local result = ""
for i, v in ipairs(fruits) do
  result = result .. v
  if i < #fruits then result = result .. "," end
end
assert(result == "apple,banana,cherry,date")
print("Tables (array) correct!")
