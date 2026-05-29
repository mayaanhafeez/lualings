-- Exercise: strings3
--
-- Lua has its own pattern-matching (similar to regex but simpler).
-- Key pattern classes:
--   %d  digit       %D  non-digit
--   %a  letter      %A  non-letter
--   %s  whitespace  %S  non-whitespace
--   %w  alphanumeric
--   .   any character
-- Quantifiers:  *  (0+)   +  (1+)   ?  (0 or 1)
-- Captures:  (pattern)  — what's inside the parens is captured
--
-- Useful functions:
--   s:find(pat)         -- returns start, end positions (or nil)
--   s:match(pat)        -- returns capture(s), or whole match
--   s:gsub(pat, repl)   -- returns new string + count of replacements

-- I AM NOT DONE

local date = "2024-07-04"

-- TODO: use string.match (or :match) to extract year, month, day
-- Pattern hint: year is 4 digits, month 2, day 2, separated by '-'
local year  = nil
local month = nil
local day   = nil

assert(year  == "2024", "year wrong: "  .. tostring(year))
assert(month == "07",   "month wrong: " .. tostring(month))
assert(day   == "04",   "day wrong: "   .. tostring(day))

-- gsub: replace all digits with '#'
local redacted = date:gsub("%d", "#")
assert(redacted == "####-##-##", "redacted wrong: " .. tostring(redacted))

-- find: does the string contain "07"?
local found = date:find("07")
assert(found ~= nil, "find should locate '07'")

print("String patterns correct!")
