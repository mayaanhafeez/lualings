# lualings 🌙

Small, broken Lua programs that you fix one by one — a hands-on way to
learn the language by doing, not reading.

> Built so I could learn Lua well enough to write
> **[TerminalMystery](https://github.com/mayaanhafeez/TerminalMystery)**,
> a terminal-based mystery game written in Lua.

---

## Inspiration

lualings is directly inspired by three excellent projects:

- **[rustlings](https://github.com/rust-lang/rustlings)** — the original,
  created by [Carol Nichols](https://github.com/carols10cents) and now
  maintained by the rust-lang community. The idea of "fix the broken program"
  as a learning format comes from here.

- **[ziglings](https://codeberg.org/ziglings/exercises)** — created by
  [Dave Gauer](https://ratfactor.com/). The numbered-exercise structure and
  the tone of the exercise comments were a strong influence.

- **[golings](https://github.com/mauricioabreu/golings)** — created by
  [Mauricio Abreu](https://github.com/mauricioabreu). The `info.toml`-style
  manifest with per-exercise hints shaped how lualings tracks progress.

---

## Prerequisites

Lua 5.4 or newer. Check with:

```
lua -v
```

---

## Quick start

```bash
git clone https://github.com/mayaanhafeez/lualings
cd lualings
lua lualings.lua run next
```

Open the exercise file it points to, read the instructions in the comments,
and fix the code. When you think you have solved it, **remove the
`-- I AM NOT DONE` line** from the file, then run it again to confirm.

---

## Commands

| Command | What it does |
|---|---|
| `lua lualings.lua run next` | Run the next unsolved exercise |
| `lua lualings.lua run <name>` | Run a specific exercise by name |
| `lua lualings.lua watch` | Re-run automatically whenever you save |
| `lua lualings.lua hint <name>` | Show a hint without spoiling the solution |
| `lua lualings.lua list` | See all exercises and your current progress |
| `lua lualings.lua verify` | Run every exercise and print a summary |

You can also use the shell wrapper directly:

```bash
chmod +x lualings
./lualings run next
```

---

## Exercises

32 exercises across 13 topics, ordered from basics to advanced:

| # | Topic | What you learn |
|---|-------|---------------|
| 01 | Hello | `print`, string literals |
| 02 | Variables | `local`, multiple assignment, `type()` |
| 03 | Numbers | `//` floor division, `%`, `^`, the `math` library |
| 04 | Strings | `..`, `#`, string methods, Lua patterns |
| 05 | Booleans | Only `false` and `nil` are falsy — `0` is truthy |
| 06 | Tables | Arrays, maps, `ipairs`, `pairs`, `table.*` |
| 07 | Control flow | `elseif`, numeric for, while, repeat-until |
| 08 | Functions | Multiple returns, `...` varargs, higher-order functions |
| 09 | Closures | Upvalues, stateful factory functions |
| 10 | Metatables | `__index`, `__add`, `__tostring` |
| 11 | OOP | The class pattern — implement a `Stack` |
| 12 | Error handling | `pcall`, `error()`, `xpcall`, error objects |
| 13 | Coroutines | `yield`/`resume`, bidirectional value passing |

Solutions live in `solutions/` if you get truly stuck — but try the hints first.

---

## How it works

Each exercise file looks roughly like this:

```lua
-- Exercise: variables1
--
-- In Lua, variables are GLOBAL by default.
-- The 'local' keyword scopes a variable to the current block.
--
-- Fix the code by declaring 'name' as a local variable.

-- I AM NOT DONE

-- TODO: declare a local variable 'name' with value "Lua learner"

print("Hello, " .. name .. "!")
assert(name == "Lua learner")
```

1. Read the comment at the top.
2. Edit the file to fix the code.
3. Remove the `-- I AM NOT DONE` line.
4. Run it — a green ✓ means you are done.

---

## Note

This project was generated with the help of
[Claude Code](https://claude.ai/code) (Anthropic).
The exercise content, runner logic, and solutions were all AI-assisted.
