module Days.Day05 (day) where

import Day (Day (..))
import qualified Data.Set as S
import Data.Char (digitToInt)
import Control.Monad (replicateM)

day :: Day
day =
    Day
        { part1 = show . solve1 . parse
        , part2 = show . solve2 . parse
        }

toOctal :: Int -> Int
toOctal n
    | n  == 0 = 0
    | otherwise = read (go n "") :: Int
    where
        go 0 acc = acc
        go x acc = 
            let (q, r) = x `quotRem` 8
            in go q (show r ++ acc)

combos :: [String] -> [[String]]
combos xs = [0..3] >>= (`replicateM` xs)

extract :: String -> [String]
extract txt
    | null begin = []
    | otherwise = part : extract rest
    where
        begin = dropWhile (/= '[') txt
        after = tail begin
        part = takeWhile (/= ']') after
        rest = drop (length part + 1) after


execute :: Int -> String -> Int
execute x ['*', d] = x * (digitToInt d)
execute x [d] = x * 10 + (digitToInt d)
execute x ['/', d] = x `div` (digitToInt d)
execute x [a, '-', '>', b] = (read result :: Int) where
    result = replace a b xStr
    replace old new = map (\c -> if c == old then new else c)
    xStr = show x
execute x "oct" = toOctal x
execute x "bksp" = x `div` 10
execute x _ = x

parse :: String -> [String]
parse ls = extract ls

solve1 :: [String] -> Int
solve1 ls = sum $ S.fromList $ map solve1All (combos ls)
    where solve1All ins = foldl solve1One 0 ins 
          solve1One x i = execute x i

solve2' :: [String] -> S.Set Int
solve2' ops = go (S.singleton 0) (S.singleton 0)
    where
        go visited frontier
            | S.null frontier = visited
            | otherwise = 
                let next = S.fromList
                        [ y
                        | x <- S.toList frontier
                        , f <- ops
                        , let y = execute x f
                        , y <= 9999
                        ]
                    unseen = S.difference next visited
                in go (S.union visited unseen) unseen

solve2 :: [String] -> Int
solve2 ls = sum $ solve2' ls
