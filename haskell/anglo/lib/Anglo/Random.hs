{-# LANGUAGE DerivingStrategies #-}

module Anglo.Random where

import Control.Monad.Random

newtype Enum' a = Enum' a
  deriving newtype (Bounded, Enum, Show)

enumRandomR :: (RandomGen g, Enum e) => (e, e) -> g -> (e, g)
enumRandomR  (lo,hi) gen = 
    let (int, gen') = randomR (fromEnum lo, fromEnum hi) gen in (toEnum int, gen')

enumRandom  :: (RandomGen g, Enum e) => g -> (e, g)
enumRandom gen = 
    let (int, gen') = random gen in (toEnum int, gen')

instance (Enum a) => Random (Enum' a) where
  random = enumRandom
  randomR = enumRandomR
