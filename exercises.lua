-- Exercise manifest for lualings
-- Each entry: name, path, hint
return {
  -- 01 Hello
  { name = "hello1",
    path = "exercises/01_hello/hello1.lua",
    hint = "Change the string inside print() to say exactly: Hello, World!" },
  { name = "hello2",
    path = "exercises/01_hello/hello2.lua",
    hint = "Use the '..' operator to join 'greeting' and 'name' with a space: greeting .. ' ' .. name" },

  -- 02 Variables
  { name = "variables1",
    path = "exercises/02_variables/variables1.lua",
    hint = "Add 'local' before the variable declaration: local name = \"Lua learner\"" },
  { name = "variables2",
    path = "exercises/02_variables/variables2.lua",
    hint = "Lua allows multiple assignment: a, b = b, a  swaps without a temp variable." },
  { name = "variables3",
    path = "exercises/02_variables/variables3.lua",
    hint = "type() returns a string. Try type(42), type('hi'), type(true), type(nil) in your head." },

  -- 03 Numbers
  { name = "numbers1",
    path = "exercises/03_numbers/numbers1.lua",
    hint = "Lua has two division operators: '/' (float) and '//' (integer/floor). 7 // 2 == 3, 7 % 2 == 1." },
  { name = "numbers2",
    path = "exercises/03_numbers/numbers2.lua",
    hint = "The math library: math.floor, math.ceil, math.sqrt, math.abs, math.max, math.min, math.pi." },

  -- 04 Strings
  { name = "strings1",
    path = "exercises/04_strings/strings1.lua",
    hint = "Use '..' to concatenate and '#' to get string length: #\"hello\" == 5." },
  { name = "strings2",
    path = "exercises/04_strings/strings2.lua",
    hint = "string.upper(s), string.lower(s), string.rep(s,n), string.sub(s,i,j), string.reverse(s)." },
  { name = "strings3",
    path = "exercises/04_strings/strings3.lua",
    hint = "string.find returns start,end positions. string.match returns captured text. '%d' matches a digit, '%a' a letter, '%s' whitespace. Use '+' for one-or-more." },

  -- 05 Booleans
  { name = "booleans1",
    path = "exercises/05_booleans/booleans1.lua",
    hint = "In Lua only 'false' and 'nil' are falsy. Zero and empty string are TRUTHY — opposite of many languages." },
  { name = "booleans2",
    path = "exercises/05_booleans/booleans2.lua",
    hint = "'and' returns its first falsy value or the last value. 'or' returns its first truthy value or the last. The pattern 'a and b or c' mimics a ternary." },

  -- 06 Tables
  { name = "tables1",
    path = "exercises/06_tables/tables1.lua",
    hint = "Tables as arrays are 1-indexed. Use #t for length, t[1] for first element, ipairs(t) to iterate in order." },
  { name = "tables2",
    path = "exercises/06_tables/tables2.lua",
    hint = "Tables as maps: t.key or t[\"key\"]. Use pairs(t) to iterate all key-value pairs (order not guaranteed)." },
  { name = "tables3",
    path = "exercises/06_tables/tables3.lua",
    hint = "table.insert(t, v) appends. table.insert(t, i, v) inserts at position. table.remove(t, i) removes. table.sort(t) sorts in place." },

  -- 07 Control flow
  { name = "if1",
    path = "exercises/07_control_flow/if1.lua",
    hint = "Lua uses 'elseif' (one word, no space) not 'else if'. Structure: if cond then ... elseif cond then ... else ... end" },
  { name = "loops1",
    path = "exercises/07_control_flow/loops1.lua",
    hint = "Numeric for: 'for i = start, stop, step do'. Step defaults to 1. To count down use a negative step." },
  { name = "loops2",
    path = "exercises/07_control_flow/loops2.lua",
    hint = "while: checks condition before each iteration. repeat-until: checks condition AFTER — always runs at least once." },
  { name = "loops3",
    path = "exercises/07_control_flow/loops3.lua",
    hint = "ipairs(t) iterates array portion (stops at first nil). pairs(t) iterates ALL keys including string ones." },

  -- 08 Functions
  { name = "functions1",
    path = "exercises/08_functions/functions1.lua",
    hint = "Functions are declared with 'function name(params) ... end' or 'local f = function(params) ... end'." },
  { name = "functions2",
    path = "exercises/08_functions/functions2.lua",
    hint = "Functions can return multiple values: 'return a, b'. Capture with 'local x, y = f()'." },
  { name = "functions3",
    path = "exercises/08_functions/functions3.lua",
    hint = "Variadic functions use '...' as the last parameter. Collect args into a table with '{...}' or count them with 'select(\"#\", ...)'." },
  { name = "functions4",
    path = "exercises/08_functions/functions4.lua",
    hint = "Functions are first-class values: pass them as arguments, store them in tables, return them from other functions." },

  -- 09 Closures
  { name = "closures1",
    path = "exercises/09_closures/closures1.lua",
    hint = "A closure 'closes over' variables from the enclosing scope (upvalues). The inner function can read and modify them." },
  { name = "closures2",
    path = "exercises/09_closures/closures2.lua",
    hint = "A factory function returns a new closure each time. Each call to the factory creates independent upvalues." },

  -- 10 Metatables
  { name = "metatables1",
    path = "exercises/10_metatables/metatables1.lua",
    hint = "setmetatable(t, mt) attaches mt to t. __index is called when a key is missing. __newindex when a new key is set." },
  { name = "metatables2",
    path = "exercises/10_metatables/metatables2.lua",
    hint = "__tostring controls tostring(). __add controls +. Both receive the operands as arguments." },

  -- 11 OOP
  { name = "oop1",
    path = "exercises/11_oop/oop1.lua",
    hint = "Set mt.__index = mt so instances look up missing keys in the class table. new() sets the metatable on a fresh table." },

  -- 12 Errors
  { name = "errors1",
    path = "exercises/12_errors/errors1.lua",
    hint = "pcall(f, ...) calls f safely. It returns true + results on success, or false + error message on failure." },
  { name = "errors2",
    path = "exercises/12_errors/errors2.lua",
    hint = "error(msg, level) raises an error. Level 2 blames the caller. xpcall(f, handler) lets you provide a custom error handler." },

  -- 13 Coroutines
  { name = "coroutines1",
    path = "exercises/13_coroutines/coroutines1.lua",
    hint = "coroutine.create(f) makes a coroutine. coroutine.resume(co) runs it until the next coroutine.yield(). resume returns true + yielded values." },
  { name = "coroutines2",
    path = "exercises/13_coroutines/coroutines2.lua",
    hint = "Values flow both ways: resume(co, val) sends val to the yield that paused the coroutine; yield(val) sends val back to resume." },
}
