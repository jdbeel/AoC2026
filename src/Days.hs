module Days (days) where

import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map

import Day (Day)
import Days.Day01 qualified as Day01
import Days.Day02 qualified as Day02
import Days.Day03 qualified as Day03
import Days.Day04 qualified as Day04
import Days.Day05 qualified as Day05

-- | Every solved day, by number. Register new days here.
days :: Map Int Day
days =
    Map.fromList
        [ (1, Day01.day),
          (2, Day02.day),
          (3, Day03.day),
          (4, Day04.day),
          (5, Day05.day)
        ]
