{-# OPTIONS_GHC -Wno-unused-top-binds #-}

module Main (main) where

import Anglo.WordData
import Data.Aeson
import Data.ByteString.Char8 (ByteString)
import Data.List qualified as List
import Data.Set qualified as Set
-- import Numeric.Linear.Algebra
import Numeric.LinearAlgebra.Data

dedupe :: Ord a => [a] -> [a]
dedupe = Set.toList . Set.fromList

flatDiphthong :: WordData -> [ByteString]
flatDiphthong wd = List.sort . dedupe $
    vowels (start wd) <>
    consonants (start wd) <>
    vowels (middle wd) <>
    consonants (middle wd) <>
    vowels (end wd) <>
    consonants (end wd)

sot :: Char
sot = '\x02'

eot :: Char
eot = '\x03'

arrangeDip :: [ByteString] -> [(Char, [Char])]
arrangeDip = foldr (\_word dips -> dips) []

parseDiphthongData :: WordData -> Matrix Double
parseDiphthongData = undefined

-- 1. Create matrix for diphthongs
-- Simply use ascii


-- 2. Create matrix for word start, diphthong and word end


main :: IO ()
main = do
    mWordData <- decodeFileStrict' "lang/en_GB.json" :: IO (Maybe WordData)
    case mWordData of
        Nothing -> putStrLn "Can't find it."
        Just wordData -> do
            let flatDiphthongs = flatDiphthong wordData
            print flatDiphthongs
            -- let wordMatrix = parseDiphthongData wordData
            -- print wordMatrix 
            