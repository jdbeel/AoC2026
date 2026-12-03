module Days.Day01 (day) where

import Day (Day (..))
import Data.Sort (sortBy)
import Data.Ord (Down (..), comparing)
import Data.Hashable (Hashable)
import qualified Data.HashMap.Strict as HM

day :: Day
day =
    Day
        { part1 = show . solve1 . parse
        , part2 = show . solve2 . parse
        }

counts :: (Eq a, Hashable a) => [a] -> HM.HashMap a Int
counts = HM.fromListWith (+) . flip zip (repeat 1)

parse :: String -> [Int]
parse ls = map (read::String->Int) $ lines ls

solve1 :: [Int] -> Int
solve1 ls = product $ map fst $ take 3 sorted where
    sorted = sortBy (comparing (Down . snd)) kvs
    kvs = HM.toList $ counts ls

solve2:: [Int] -> Int
solve2 ls = product $ map fst $ take 3 sorted where
    sorted = sortBy (comparing snd) kvs
    kvs = HM.toList $ counts ls
