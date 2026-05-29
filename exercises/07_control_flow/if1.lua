-- Exercise: if1
--
-- Lua's conditional syntax:
--   if condition then
--     ...
--   elseif other_condition then   -- note: 'elseif' is ONE word
--     ...
--   else
--     ...
--   end
--
-- Comparison operators: ==  ~=  <  >  <=  >=
-- (~= means "not equal" — Lua uses ~= instead of !=)

-- I AM NOT DONE

local function grade(score)
  -- TODO: return the correct letter grade
  -- 90-100 => "A", 80-89 => "B", 70-79 => "C", 60-69 => "D", else => "F"
  return "?"
end

assert(grade(95) == "A", "95 should be A")
assert(grade(85) == "B", "85 should be B")
assert(grade(75) == "C", "75 should be C")
assert(grade(65) == "D", "65 should be D")
assert(grade(55) == "F", "55 should be F")
assert(grade(100) == "A", "100 should be A")
assert(grade(60)  == "D", "60 should be D")

print("if/elseif/else correct!")
