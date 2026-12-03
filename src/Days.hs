module Days (days) where

import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map

import Day (Day)
import Days.Day01 qualified as Day01

-- | Every solved day, by number. Register new days here.
days :: Map Int Day
days =
    Map.fromList
        [ (1, Day01.day)
        ]
