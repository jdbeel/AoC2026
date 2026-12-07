module Days (days) where

import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map

import Day (Day)
import Days.Day01 qualified as Day01
import Days.Day02 qualified as Day02
import Days.Day03 qualified as Day03

-- | Every solved day, by number. Register new days here.
days :: Map Int Day
days =
    Map.fromList
        [ (1, Day01.day),
          (2, Day02.day),
          (3, Day03.day)
        ]
