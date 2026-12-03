module Day (Day (..)) where

-- | A day's solution. Each part takes the raw puzzle input and returns
-- the answer as text.
data Day = Day
    { part1 :: String -> String
    , part2 :: String -> String
    }
