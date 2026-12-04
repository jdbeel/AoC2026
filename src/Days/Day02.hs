module Days.Day02 (day) where

import Day (Day (..))
import Data.List (sortOn)
import Data.Ord (Down(..))
import Data.Maybe (fromJust)

day :: Day
day =
    Day
        { part1 = show . solve1 . parse
        , part2 = show . solve2 . parse
        }

data Waypoint = Red | Orange | Yellow | Green | Blue | Violet
    deriving (Eq, Ord, Bounded, Show)

instance Enum Waypoint where
    fromEnum :: Waypoint -> Int
    fromEnum Red = 0
    fromEnum Orange = 1
    fromEnum Yellow = 2
    fromEnum Green = 3
    fromEnum Blue = 4
    fromEnum Violet = 5

    toEnum :: Int -> Waypoint
    toEnum 0 = Red
    toEnum 1 = Orange
    toEnum 2 = Yellow
    toEnum 3 = Green
    toEnum 4 = Blue
    toEnum 5 = Violet
    toEnum _ = Red

    succ w
        | w == maxBound = minBound
        | otherwise = toEnum (fromEnum w + 1)
    
    pred w
        | w == minBound = maxBound
        | otherwise = toEnum (fromEnum w - 1)

waypointDistance :: Waypoint -> Waypoint -> Int
waypointDistance wa wb
    | succ wa == wb = 1
    | otherwise = 1 + waypointDistance (succ wa) wb

toWaypoint :: Char -> Maybe Waypoint
toWaypoint 'r' = Just Red
toWaypoint 'o' = Just Orange
toWaypoint 'y' = Just Yellow
toWaypoint 'g' = Just Green
toWaypoint 'b' = Just Blue
toWaypoint 'v' = Just Violet
toWaypoint _ = Nothing

parse :: String -> [Waypoint]
parse ls = map (fromJust . toWaypoint) ls

distance' :: (Waypoint, Int) -> Waypoint -> (Waypoint, Int)
distance' (start, tot) end = (end, tot + (waypointDistance start end)) where

distance :: [Waypoint] -> Int
distance path = snd $ foldl distance' (Red, 0) path

rearrange :: [Waypoint] -> [Waypoint]
rearrange waypoints = rearrange' Red waypoints

rearrange' :: Waypoint -> [Waypoint] -> [Waypoint]
rearrange' _ [] = []
rearrange' start waypoints = sortOn (\x -> Down $ waypointDistance start x) waypoints

solve1 :: [Waypoint] -> Int
solve1 ls = distance ls

solve2:: [Waypoint] -> Int
solve2 ls = distance $ rearrange ls
