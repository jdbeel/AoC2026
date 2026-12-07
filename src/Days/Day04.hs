module Days.Day04 (day) where

import Day (Day (..))
import qualified Data.Set as S

day :: Day
day =
    Day
        { part1 = show . solve1 . parse
        , part2 = show . solve2 . parse
        }

parse :: String -> [String]
parse ls = lines ls

substrEq :: String -> String -> Bool
substrEq "" "" = True
substrEq _ "" = True
substrEq "" _ = True
substrEq (x:xs) (y:ys)
    | x == y || (x == '?' || y == '?') = substrEq xs ys
    | otherwise = False

-- Equality over the cartesian product, necessary unless we want to only compare
-- neighbors (spoiler, we don't)
allEqual :: [String] -> Bool
allEqual xs = and $ concat [[substrEq x y | y <- xs] | x <- xs]

allSubs :: Int -> String -> [String]
allSubs n s
    | length s >= n = take n s : allSubs n (drop n s)
    | otherwise = [s]

solve1 :: [String] -> Int
solve1 ls = foldl f 0 ls where
    f tot s = tot + (solve1' 1 s)
    solve1' n s
        | allEqual $ allSubs n s = n
        | otherwise = solve1' (n + 1) s

solve2 :: [String] -> Int
solve2 ls = solve1 [concat ls]
