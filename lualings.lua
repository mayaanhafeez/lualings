#!/usr/bin/env lua
-- lualings: Learn Lua by fixing small broken programs
-- Usage: lua lualings.lua <command> [args]

local C = {
  reset  = "\27[0m",
  bold   = "\27[1m",
  red    = "\27[31m",
  green  = "\27[32m",
  yellow = "\27[33m",
  blue   = "\27[34m",
  cyan   = "\27[36m",
}

local function c(col, text) return C[col] .. text .. C.reset end
local function bold(text) return C.bold .. text .. C.reset end

-- Resolve the directory containing this script so paths work regardless of CWD
local script_dir
do
  local src = arg[0] or "lualings.lua"
  script_dir = src:match("^(.*[/\\])") or "./"
end

-- Load exercise manifest (exercises.lua lives next to this script)
local exercises
do
  local path = script_dir .. "exercises.lua"
  local chunk, err = loadfile(path)
  if not chunk then
    io.stderr:write("Cannot load exercises.lua: " .. tostring(err) .. "\n")
    os.exit(1)
  end
  exercises = chunk()
end

local function is_not_done(path)
  local f = io.open(path, "r")
  if not f then return true end
  local content = f:read("*a")
  f:close()
  return content:find("-- I AM NOT DONE", 1, true) ~= nil
end

local function run_file(path)
  local quoted = path:gsub('"', '\\"')
  local handle = io.popen('lua "' .. quoted .. '" 2>&1')
  if not handle then return false, "Could not execute lua" end
  local output = handle:read("*a")
  local ok, kind, code = handle:close()
  local success
  if kind then
    success = (kind == "exit" and code == 0)
  else
    success = (ok == true)
  end
  return success, output
end

local function find_by_name(name)
  for _, ex in ipairs(exercises) do
    if ex.name == name then return ex end
  end
end

local function next_pending()
  for _, ex in ipairs(exercises) do
    local full = script_dir .. ex.path
    if is_not_done(full) then return ex end
  end
end

local function print_output(output, success)
  local col = success and "cyan" or "red"
  for line in (output .. "\n"):gmatch("([^\n]*)\n") do
    if line ~= "" then print(c(col, "   " .. line)) end
  end
end

local function display_run(ex, show_header)
  local full = script_dir .. ex.path

  if show_header then
    print(bold("Exercise: " .. ex.name))
    print(c("blue", "File:     " .. ex.path))
    print()
  end

  if is_not_done(full) then
    local ok, output = run_file(full)
    if ok then
      print(c("yellow", "⚡ File runs, but '-- I AM NOT DONE' is still present."))
      print(c("yellow", "   Remove that line from " .. ex.path .. " when you have solved it."))
    else
      print(c("red", "✗  " .. ex.name .. " — errors:"))
      print_output(output, false)
      print()
      print(c("yellow", "💡  lua lualings.lua hint " .. ex.name))
    end
    return false
  end

  local ok, output = run_file(full)
  if ok then
    print(c("green", "✓  " .. ex.name .. " — solved!"))
    if output ~= "" then
      print(c("cyan", "Output:"))
      print_output(output, true)
    end
    return true
  else
    print(c("red", "✗  " .. ex.name .. " — errors after removing marker:"))
    print_output(output, false)
    print()
    print(c("yellow", "💡  lua lualings.lua hint " .. ex.name))
    return false
  end
end

-- ─── commands ───────────────────────────────────────────────────────────────

local cmd  = arg[1] or "help"
local arg2 = arg[2]

if cmd == "run" then
  local ex
  if not arg2 or arg2 == "next" then
    ex = next_pending()
    if not ex then
      print(c("green", bold("🎉  All exercises complete — you know Lua!")))
      os.exit(0)
    end
  else
    ex = find_by_name(arg2)
    if not ex then
      io.stderr:write(c("red", "Exercise '" .. arg2 .. "' not found.\n"))
      io.stderr:write("Run 'lua lualings.lua list' to see available exercises.\n")
      os.exit(1)
    end
  end
  display_run(ex, true)

elseif cmd == "hint" then
  if not arg2 then
    io.stderr:write("Usage: lua lualings.lua hint <exercise-name>\n")
    os.exit(1)
  end
  local ex = find_by_name(arg2)
  if not ex then
    io.stderr:write(c("red", "Exercise '" .. arg2 .. "' not found.\n"))
    os.exit(1)
  end
  print(c("yellow", bold("Hint — " .. ex.name .. ":")))
  print(ex.hint)

elseif cmd == "list" then
  local done_count = 0
  local total = #exercises
  print(bold(string.format("%-22s %-9s %s", "NAME", "STATUS", "PATH")))
  print(string.rep("─", 70))
  for _, ex in ipairs(exercises) do
    local full = script_dir .. ex.path
    local status
    if is_not_done(full) then
      status = c("red", "pending")
    else
      local ok = run_file(full)
      if ok then
        status = c("green", "done   ")
        done_count = done_count + 1
      else
        status = c("red", "failing")
      end
    end
    print(string.format("%-22s %s  %s", ex.name, status, ex.path))
  end
  print()
  local pct = math.floor(done_count / total * 100)
  print(string.format("Progress: %s%d/%d%s (%d%%)", C.bold, done_count, total, C.reset, pct))

elseif cmd == "verify" then
  local passed, failed = 0, 0
  for _, ex in ipairs(exercises) do
    local ok = display_run(ex, false)
    if ok then passed = passed + 1 else failed = failed + 1 end
    print()
  end
  print(string.rep("─", 50))
  print(string.format("%s  %d passed%s   %s  %d failed%s",
    C.green, passed, C.reset, C.red, failed, C.reset))

elseif cmd == "watch" then
  print(bold(c("cyan", "lualings — watch mode")))
  print(c("cyan", "Edit and save exercise files; this updates automatically."))
  print(c("cyan", "Press Ctrl+C to stop.\n"))

  local function mtime(path)
    -- macOS stat
    local h = io.popen('stat -f %m "' .. path .. '" 2>/dev/null')
    if h then
      local v = h:read("*l"); h:close()
      if tonumber(v) then return tonumber(v) end
    end
    -- GNU/Linux stat
    h = io.popen('stat -c %Y "' .. path .. '" 2>/dev/null')
    if h then
      local v = h:read("*l"); h:close()
      if tonumber(v) then return tonumber(v) end
    end
    return 0
  end

  local seen = {}
  local last_name = nil

  while true do
    local ex = next_pending()
    if not ex then
      io.write("\27[2J\27[H"); io.flush()
      print(c("green", bold("🎉  All exercises complete — you know Lua!")))
      break
    end

    local full = script_dir .. ex.path
    local t = mtime(full)

    if ex.name ~= last_name or t ~= seen[full] then
      seen[full] = t
      last_name = ex.name
      io.write("\27[2J\27[H"); io.flush()
      display_run(ex, true)
    end

    os.execute("sleep 1")
  end

else
  print(bold("lualings") .. " — Learn Lua by fixing small broken programs\n")
  print(bold("Commands:"))
  print("  lua lualings.lua run [next|<name>]   Run next or a named exercise")
  print("  lua lualings.lua watch               Watch mode — auto-runs on file save")
  print("  lua lualings.lua hint <name>         Show a hint for an exercise")
  print("  lua lualings.lua list                List all exercises with status")
  print("  lua lualings.lua verify              Run every exercise")
  print()
  print(bold("Quick start:"))
  print("  lua lualings.lua run next")
end
