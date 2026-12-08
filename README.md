# Advent of Code

My [Advent of Code](https://adventofcode.com) solutions for every year, mostly in Elixir.

- **Solutions** are modules under `lib/aoc/yYYYY/dayDD.ex` with `part1/1` and `part2/1`, tested in `test/aoc/yYYYY/`.
- **Notebooks** under `notebooks/YYYY/` are [Livebook](https://livebook.dev) explorations and visualizations. Older years were solved entirely in Livebook.
- **Other languages** live under `other/<language>/` (Ruby, Node, Go so far) and can be compared side by side with the Elixir solution.
- **Shared helpers** grow in `lib/aoc/`: `Aoc.Parse` (lines, paragraphs, integers), `Aoc.Grid` (`{row, col}` maps, neighbors, turning, rendering), and `Aoc.Search` (BFS, distances, Dijkstra).

## Daily loop

```sh
mix aoc.new                 # scaffold today's solution + test, fetch input, fill in the examples (in December)
mix aoc.new 2026 3 --notebook   # a specific day, plus a Livebook that loads the project

bin/watch 2026 3            # in a side pane: rerun that day's tests on every save
mix aoc.test 2026 3         # or run them once (extra args go to `mix test`)
mix aoc.solve               # run today's solution against the real input, with timings

mix aoc.new                 # again after each star: records your answer, adds part 2
mix test --include input    # check every recorded answer against the real inputs
```

`mix aoc.new` is the one command to re-run as you go. It never overwrites files or anything you've edited; it re-downloads the puzzle page and fills in whatever placeholders the page can now answer:

| When you run it | It fills in |
|-----------------|-------------|
| at the start | part 1's examples and their expected answers |
| after part 1's star | part 2's examples and answers, and your part 1 answer |
| after part 2's star | your part 2 answer |

The examples come from the puzzle page by heuristic, each in its own `describe` (part 2's tests go alongside part 1's when they share an input). An answer it can't pin down is left as `:expected`, so check what it filled in, fill in any blanks, and paste an example yourself when it finds none. Work in red/green until it passes, then `mix aoc.solve` for the real answer. Once you've submitted it, `mix aoc.solve` marks answers the site accepted with `✓` (or `✗` if a later change broke one) and reminds you if the test hasn't recorded them yet.

`bin/watch` needs [watchexec](https://github.com/watchexec/watchexec) (`brew install watchexec`).

## Other languages

Any language can join in by following one contract: **read the puzzle input on stdin; print the part 1 answer on the first line and part 2 on the second.**

```sh
mix aoc.new 2026 3 --lang ruby --lang go   # starter files (Elixir ones are created too, if missing)
mix aoc.solve 2026 3 --lang ruby           # run just Ruby
mix aoc.solve 2026 3 --all                 # Elixir and every other language, compared
mix aoc.solve 2026 3 --all --input path/to/example.txt
```

```
2017 day 1

          part 1  part 2  time
  elixir  1044    1054    952µs
  ruby    1044    1054    71.3ms
  node    1044    1054    160.5ms
  go      1044    1054    6.7ms
```

Answers that disagree with the first row are marked `✗`. Times are for the whole process, so they include interpreter startup (and not Go's build step).

| Language | Solution file | Runs with |
|----------|---------------|-----------|
| Ruby | `other/ruby/YYYY/dayDD.rb` | `ruby` |
| Node | `other/node/YYYY/dayDD.mjs` | `node` |
| Go | `other/go/YYYY/dayDD/main.go` | `go build` (module in `other/go/go.mod`), then the binary |

To add a language, add an entry to `Aoc.Polyglot.languages/0` and a starter template at `priv/templates/other/<name>.eex`.

## Inputs

Inputs are cached at `inputs/YYYY/DD.txt` (and puzzle pages at `inputs/YYYY/DD.html`) and are **gitignored**, because the Advent of Code author asks that inputs not be published.

To download them, put your adventofcode.com `session` cookie in `AOC_SESSION` or in `~/.config/aoc/session`. Inputs are downloaded once and never re-requested, and nothing is requested before a puzzle unlocks. The site asks automated tools to identify themselves, so set `AOC_USER_AGENT` to something with a way to reach you, such as this repo's URL.

## Notebooks

A notebook loads this project as a path dependency, so it can call solution modules and helpers directly:

```elixir
Mix.install([
  {:aoc, path: Path.join(__DIR__, "../..")},
  {:kino, "~> 0.14"}
])
```

`__DIR__` only resolves once the notebook has been saved inside `notebooks/`. After editing code in `lib/`, reconnect the runtime to pick up the change.

## Highlights

- 2016 day 1: solved twice, by transforming a position and with a `Citywalk` GenServer
- 2021: solved alongside [José Valim's streams](notebooks/2021/README.md)
  - [day 6](notebooks/2021/day06.livemd): charting exponential growth
  - [day 9](notebooks/2021/day09.livemd): graphing the seafloor
  - [day 10](notebooks/2021/day10.livemd): writing a parser
  - [day 12](notebooks/2021/day12.livemd): building a graph
  - [day 13](notebooks/2021/day13.livemd): folding paper
- 2022 [day 8](notebooks/2022/day08.livemd): mapping trees with a VegaLite chart
- 2024 [day 6](notebooks/2024/day06.livemd): an animated, step-by-step guard patrol

## Index

Generated by `mix aoc.readme` (which `mix aoc.new` also runs).

<!-- aoc:index:start -->

### 2026

| Day | Solution | Notebook | Other |
|----:|----------|----------|-------|
| [1](https://adventofcode.com/2026/day/1) | [day01.ex](lib/aoc/y2026/day01.ex) |  |  |
| [2](https://adventofcode.com/2026/day/2) | [day02.ex](lib/aoc/y2026/day02.ex) |  |  |
| [3](https://adventofcode.com/2026/day/3) | [day03.ex](lib/aoc/y2026/day03.ex) |  |  |
| [4](https://adventofcode.com/2026/day/4) | [day04.ex](lib/aoc/y2026/day04.ex) |  |  |
| [5](https://adventofcode.com/2026/day/5) | [day05.ex](lib/aoc/y2026/day05.ex) |  |  |
| [6](https://adventofcode.com/2026/day/6) | [day06.ex](lib/aoc/y2026/day06.ex) |  |  |
| [7](https://adventofcode.com/2026/day/7) | [day07.ex](lib/aoc/y2026/day07.ex) |  |  |
| [8](https://adventofcode.com/2026/day/8) | [day08.ex](lib/aoc/y2026/day08.ex) |  |  |

### 2024

| Day | Solution | Notebook | Other |
|----:|----------|----------|-------|
| [1](https://adventofcode.com/2024/day/1) | [day01.ex](lib/aoc/y2024/day01.ex) | [day01.livemd](notebooks/2024/day01.livemd) |  |
| [2](https://adventofcode.com/2024/day/2) | [day02.ex](lib/aoc/y2024/day02.ex) | [day02.livemd](notebooks/2024/day02.livemd) |  |
| [3](https://adventofcode.com/2024/day/3) | [day03.ex](lib/aoc/y2024/day03.ex) | [day03.livemd](notebooks/2024/day03.livemd) |  |
| [4](https://adventofcode.com/2024/day/4) | [day04.ex](lib/aoc/y2024/day04.ex) | [day04.livemd](notebooks/2024/day04.livemd) |  |
| [5](https://adventofcode.com/2024/day/5) | [day05.ex](lib/aoc/y2024/day05.ex) | [day05.livemd](notebooks/2024/day05.livemd) |  |
| [6](https://adventofcode.com/2024/day/6) | [day06.ex](lib/aoc/y2024/day06.ex) | [day06.livemd](notebooks/2024/day06.livemd) |  |
| [7](https://adventofcode.com/2024/day/7) | [day07.ex](lib/aoc/y2024/day07.ex) | [day07.livemd](notebooks/2024/day07.livemd) |  |
| [8](https://adventofcode.com/2024/day/8) | [day08.ex](lib/aoc/y2024/day08.ex) |  |  |

### 2023

| Day | Solution | Notebook | Other |
|----:|----------|----------|-------|
| [1](https://adventofcode.com/2023/day/1) | [day01.ex](lib/aoc/y2023/day01.ex) | [day01.livemd](notebooks/2023/day01.livemd) |  |
| [2](https://adventofcode.com/2023/day/2) | [day02.ex](lib/aoc/y2023/day02.ex) | [day02.livemd](notebooks/2023/day02.livemd) |  |

### 2022

| Day | Solution | Notebook | Other |
|----:|----------|----------|-------|
| [1](https://adventofcode.com/2022/day/1) | [day01.ex](lib/aoc/y2022/day01.ex) | [day01.livemd](notebooks/2022/day01.livemd) |  |
| [2](https://adventofcode.com/2022/day/2) | [day02.ex](lib/aoc/y2022/day02.ex) | [day02.livemd](notebooks/2022/day02.livemd) |  |
| [3](https://adventofcode.com/2022/day/3) | [day03.ex](lib/aoc/y2022/day03.ex) | [day03.livemd](notebooks/2022/day03.livemd) |  |
| [4](https://adventofcode.com/2022/day/4) | [day04.ex](lib/aoc/y2022/day04.ex) | [day04.livemd](notebooks/2022/day04.livemd) |  |
| [5](https://adventofcode.com/2022/day/5) | [day05.ex](lib/aoc/y2022/day05.ex) | [day05.livemd](notebooks/2022/day05.livemd) |  |
| [6](https://adventofcode.com/2022/day/6) | [day06.ex](lib/aoc/y2022/day06.ex) | [day06.livemd](notebooks/2022/day06.livemd) |  |
| [7](https://adventofcode.com/2022/day/7) | [day07.ex](lib/aoc/y2022/day07.ex) | [day07.livemd](notebooks/2022/day07.livemd) |  |
| [8](https://adventofcode.com/2022/day/8) | [day08.ex](lib/aoc/y2022/day08.ex) | [day08.livemd](notebooks/2022/day08.livemd) |  |

### 2021

| Day | Solution | Notebook | Other |
|----:|----------|----------|-------|
| [1](https://adventofcode.com/2021/day/1) | [day01.ex](lib/aoc/y2021/day01.ex) | [day01.livemd](notebooks/2021/day01.livemd) |  |
| [2](https://adventofcode.com/2021/day/2) | [day02.ex](lib/aoc/y2021/day02.ex) | [day02.livemd](notebooks/2021/day02.livemd) |  |
| [3](https://adventofcode.com/2021/day/3) | [day03.ex](lib/aoc/y2021/day03.ex) | [day03.livemd](notebooks/2021/day03.livemd) |  |
| [4](https://adventofcode.com/2021/day/4) | [day04.ex](lib/aoc/y2021/day04.ex) | [day04.livemd](notebooks/2021/day04.livemd) |  |
| [5](https://adventofcode.com/2021/day/5) | [day05.ex](lib/aoc/y2021/day05.ex) | [day05.livemd](notebooks/2021/day05.livemd) |  |
| [6](https://adventofcode.com/2021/day/6) | [day06.ex](lib/aoc/y2021/day06.ex) | [day06.livemd](notebooks/2021/day06.livemd) |  |
| [7](https://adventofcode.com/2021/day/7) | [day07.ex](lib/aoc/y2021/day07.ex) | [day07.livemd](notebooks/2021/day07.livemd) |  |
| [8](https://adventofcode.com/2021/day/8) | [day08.ex](lib/aoc/y2021/day08.ex) | [day08.livemd](notebooks/2021/day08.livemd) |  |
| [9](https://adventofcode.com/2021/day/9) | [day09.ex](lib/aoc/y2021/day09.ex) | [day09.livemd](notebooks/2021/day09.livemd) |  |
| [10](https://adventofcode.com/2021/day/10) | [day10.ex](lib/aoc/y2021/day10.ex) | [day10.livemd](notebooks/2021/day10.livemd) |  |
| [11](https://adventofcode.com/2021/day/11) | [day11.ex](lib/aoc/y2021/day11.ex) | [day11.livemd](notebooks/2021/day11.livemd) |  |
| [12](https://adventofcode.com/2021/day/12) | [day12.ex](lib/aoc/y2021/day12.ex) | [day12.livemd](notebooks/2021/day12.livemd) |  |
| [13](https://adventofcode.com/2021/day/13) | [day13.ex](lib/aoc/y2021/day13.ex) | [day13.livemd](notebooks/2021/day13.livemd) |  |
| [14](https://adventofcode.com/2021/day/14) | [day14.ex](lib/aoc/y2021/day14.ex) | [day14.livemd](notebooks/2021/day14.livemd) |  |
| [15](https://adventofcode.com/2021/day/15) | [day15.ex](lib/aoc/y2021/day15.ex) | [day15.livemd](notebooks/2021/day15.livemd) |  |

### 2017

| Day | Solution | Notebook | Other |
|----:|----------|----------|-------|
| [1](https://adventofcode.com/2017/day/1) | [day01.ex](lib/aoc/y2017/day01.ex) |  | [ruby](other/ruby/2017/day01.rb), [node](other/node/2017/day01.mjs), [go](other/go/2017/day01/main.go) |
| [2](https://adventofcode.com/2017/day/2) | [day02.ex](lib/aoc/y2017/day02.ex) |  |  |
| [3](https://adventofcode.com/2017/day/3) | [day03.ex](lib/aoc/y2017/day03.ex) |  |  |

### 2016

| Day | Solution | Notebook | Other |
|----:|----------|----------|-------|
| [1](https://adventofcode.com/2016/day/1) | [day01.ex](lib/aoc/y2016/day01.ex) |  |  |

### 2015

| Day | Solution | Notebook | Other |
|----:|----------|----------|-------|
| [1](https://adventofcode.com/2015/day/1) | [day01.ex](lib/aoc/y2015/day01.ex) | [day01.livemd](notebooks/2015/day01.livemd) |  |
| [2](https://adventofcode.com/2015/day/2) | [day02.ex](lib/aoc/y2015/day02.ex) | [day02.livemd](notebooks/2015/day02.livemd) |  |
| [3](https://adventofcode.com/2015/day/3) | [day03.ex](lib/aoc/y2015/day03.ex) | [day03.livemd](notebooks/2015/day03.livemd) |  |

<!-- aoc:index:stop -->
