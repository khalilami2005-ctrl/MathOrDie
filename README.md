# MathOrDie

A turn-based combat game in Lua where your weapon is math.

## how it works

You choose a warrior and fight through 3 increasingly difficult enemies.
To attack, you must solve a math problem before the timer runs out.
Answer wrong or too slow and the enemy strikes instead.

## warriors

| name  | difficulty | hp  | atk |
|-------|------------|-----|-----|
| kalis | easy       | 100 | 15  |
| ryven | medium     | 75  | 10  |
| borum | hard       | 50  | 5   |

> the harder the warrior, the less damage you deal.

## enemies

| name      | level | hp  | atk |
|-----------|-------|-----|-----|
| ertemis   | 1     | 40  | 8   |
| groz      | 2     | 70  | 12  |
| strikniak | 3     | 100 | 21  |

## math by level

- **level 1** — addition / subtraction
- **level 2** — multiplication / division
- **level 3** — equations  `a * ? + b = c`

## rules

- answer within 10 seconds or the enemy attacks
- wrong answer = enemy attacks
- correct answer = you attack
- your hp carries over between fights

## how to run

```bash
lua main.lua
```

> requires [Lua](https://www.lua.org/) to be installed.

## built with

- Lua 5.1
- SciTE
