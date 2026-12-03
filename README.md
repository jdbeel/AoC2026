# AoC2026

Advent of Code 2026 in Haskell (GHC 9.6, Cabal).

Run a day from the repo root:

    cabal run aoc2026 -- 1                           # reads inputs/day01.txt
    cabal run aoc2026 -- 1 inputs/day01_small.txt    # reads the given file

Files in `inputs/` are not tracked by git.

To add a day:

1. Copy `src/Days/Day01.hs` to `src/Days/Day02.hs` and rename the module.
2. Register it in `src/Days.hs`.
3. Add it to `exposed-modules` in `aoc2026.cabal`.
