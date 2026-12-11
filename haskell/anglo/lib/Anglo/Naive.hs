{-# LANGUAGE OverloadedStrings #-}

module Anglo.Naive where

import Anglo.WordData
import Control.Monad.Random
import Control.Monad.State
import Data.Bifunctor
import Data.ByteString.Char8 (ByteString)

genWord :: MonadRandom m => WordData -> m ByteString
genWord wordData = do
    startingType <- getRandomR (Vowel, Consonant)
    wordLength <- getRandomR (5 :: Int, 8 :: Int)
    (word, _) <- flip execStateT ("" :: ByteString, startingType) $ do
        firstDip <- uniform $ getOptions startingType (start wordData)
        modify (first (<> firstDip))
        replicateM_ (wordLength - 2) $ do
            modify (second flipType)
            curType <- gets snd
            nextDip <- uniform $ getOptions curType (middle wordData)
            modify (first (<> nextDip))
        modify (second flipType)
        curType <- gets snd
        lastDip <- uniform $ getOptions curType (end wordData)
        modify (first (<> lastDip))
    pure word
