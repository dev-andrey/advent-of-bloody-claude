# Advent of Code in Blood

The goal of this repository was to see how Claude Opus 5.6 copes with a new programming language that has few code examples to learn from. The language is [Blood](https://blood-lang.org), which is still in early pre-alpha, and the test was Advent of Code 2026.

Opus was very successful. It solved all 12 days in Blood and earned all 24 stars. It did need one nudge: its first attempt at day 10 part two ran out of memory, and it found a better approach after being questioned about how long it was taking.

## About the code

One folder per day, shared input helpers, and a test against each puzzle's sample. Tested with Blood 0.0.22 on Linux x86-64.

## Set up

Blood needs Clang 16 or newer. On a Mac it needs macOS 15 or newer on Apple Silicon, with the Xcode Command Line Tools. Read `install.sh` before you run it.

```sh
curl -fsSLO https://github.com/anomalyco/blood/raw/HEAD/tools/install/install.sh
sh install.sh --version 0.0.22
export PATH="$HOME/.blood/bin:$PATH"
blood test        # run from this folder; day 00 and the helpers should pass
```

`package.blood` pins the compiler to 0.0.22. To move to a newer one, run `blood toolchain install X.Y.Z`, then `blood toolchain use X.Y.Z`.

## Solve a day

```sh
./new-day.sh 1                        # or ./new-day.sh 1 2025
# save the sample as inputs/2026/01-sample.txt and your input as inputs/2026/01.txt
blood test y2026/d01/d01.blood        # sample tests for that day
blood run aoc.y2026.d01.main          # both answers for your input
blood run --release aoc.y2026.d01.main              # optimized build
blood run aoc.y2026.d01.main -- some/other.txt      # a different input file
```

1. Save the sample file and set the expected answer for part one in `d01_tests.blood`. The new test fails until you do.
2. Write `part_one` in `d01.blood`. The template's body is only a placeholder.
3. When part two unlocks, delete the `@skip` line, set its expected answer and write `part_two`.

If an answer is text rather than a number, change that function's return type to `str`.

## Layout

| Path | What it is |
|---|---|
| `y2026/d00/` | A made-up puzzle that proves the kit works |
| `y2026/dNN/dNN.blood` | `part_one`, `part_two` and `main` for a day |
| `y2026/dNN/dNN_tests.blood` | The expected answers for the sample |
| `input/input.blood` | `load`, `lines`, `ints` and `report`, shared by all days |
| `template/` | What `new-day.sh` copies |
| `inputs/YEAR/DD.txt`, `DD-sample.txt` | Your input and the sample, ignored by Git |

Advent of Code asks people not to publish puzzle text or inputs. `inputs/` holds both and is ignored by Git. Do not paste puzzle text into code or comments. In a fresh clone, a day's sample tests fail until you save its sample file again.

## Blood notes

- `blood run` needs the program's name, such as `aoc.y2026.d01.main`, because there is no default entry.
- `"""` strings treat `$` as interpolation and refuse a stray `\`. Use `r#"..."#` to keep text as it is.
- Integer overflow and out-of-range indexes stop the program instead of giving a wrong answer.
- `blood lint` reports `unused_fails` when a part no longer parses numbers. Remove the error it names from the `fails` list.
- `blood guide std` lists the standard library, and `blood guide language` covers the syntax.
