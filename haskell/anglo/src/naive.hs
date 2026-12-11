{-# LANGUAGE DerivingVia  #-}
{-# LANGUAGE OverloadedLists #-}
{-# LANGUAGE OverloadedStrings #-}
{-# OPTIONS_GHC -Wno-orphans #-}

module Main (main) where

import Anglo.Naive
import Anglo.WordData
import Data.Aeson
import Data.ByteString.Char8 qualified as BS


-- modify and return!


main ∷ IO ()
main = do
    mWordData <- decodeFileStrict' "lang/en_GB.json" :: IO (Maybe WordData)
    case mWordData of
        Nothing -> putStrLn "Can't find it."
        Just wordData -> do
            word <- genWord wordData
            BS.putStrLn word
            
