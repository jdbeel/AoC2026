module Days.Day03 (day) where

import Day (Day (..))
import qualified Data.Set as S

day :: Day
day =
    Day
        { part1 = show . solve1 . parse
        , part2 = show . solve2 . parse
        }

type Pos = (Int, Int)

parse :: String -> S.Set Pos
parse ls = S.fromList
    [
    (r, c) | (r, line) <- zip [0..] (lines ls)
    , (c, '#') <- zip [0..] line
    ]

-- The lesson from today's AoC: list comprehensions in haskell
-- are crazy.

solve1 :: S.Set Pos -> Int
solve1 ls = length
    [ ()
    | (r, c) <- S.toList ls
    , (r', c') <- S.toList ls
    , r == r' && c' > c
    , let s = c' - c
    , (r + s, c) `S.member` ls
    , (r + s, c') `S.member` ls
    ]

solve2 :: S.Set Pos -> Int
solve2 ls = (`div` 4) $ length
    [ ()
    | p@(r, c) <- S.toList ls
    , q@(r', c') <- S.toList ls
    , p /= q
    , let (dr, dc) = (r' - r, c' - c)
    , let rr = (r' + dc, c' - dr)
    , let rs = (r + dc, c - dr)
    , rr `S.member` ls
    , rs `S.member` ls
    ]
