module Main (main) where

import Data.Map.Strict qualified as Map
import System.Environment (getArgs)
import System.Exit (die)
import Text.Printf (printf)
import Text.Read (readMaybe)

import Day (Day (..))
import Days (days)

main :: IO ()
main = do
    args <- getArgs
    case args of
        [n] -> withDay n $ \num -> run num (defaultInput num)
        [n, path] -> withDay n $ \num -> run num path
        _ -> die "Usage: aoc2026 <day> [input file]"

defaultInput :: Int -> FilePath
defaultInput = printf "inputs/day%02d.txt"

withDay :: String -> (Int -> Day -> IO ()) -> IO ()
withDay arg action =
    case readMaybe arg of
        Nothing -> die $ "Not a day number: " ++ arg
        Just num ->
            maybe (die $ "No solution for day " ++ show num) (action num) (Map.lookup num days)

run :: Int -> FilePath -> Day -> IO ()
run num path day = do
    input <- readFile path
    putStrLn $ "Day " ++ show num
    putStrLn $ "Result (Part 1): " ++ part1 day input
    putStrLn $ "Result (Part 2): " ++ part2 day input
