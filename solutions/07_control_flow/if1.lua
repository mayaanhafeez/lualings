-- SOLUTION
local function grade(score)
  if     score >= 90 then return "A"
  elseif score >= 80 then return "B"
  elseif score >= 70 then return "C"
  elseif score >= 60 then return "D"
  else                    return "F"
  end
end
assert(grade(95)=="A"); assert(grade(85)=="B"); assert(grade(75)=="C")
assert(grade(65)=="D"); assert(grade(55)=="F"); assert(grade(100)=="A")
print("if/elseif/else correct!")
