{-# LANGUAGE DerivingVia  #-}
{-# LANGUAGE OverloadedLists #-}
{-# LANGUAGE OverloadedStrings #-}
{-# OPTIONS_GHC -Wno-orphans #-}

module Main (main) where

import Control.Monad.Random
import Control.Monad.State
import Data.Aeson
import Data.Aeson.Types
import Data.Bifunctor
import Data.ByteString.Char8 (ByteString)
import Data.ByteString.Char8 qualified as BS
import Data.Text.Encoding
import GHC.Generics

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

data DipType = Vowel | Consonant
    deriving stock (Enum, Bounded, Generic)
    deriving (Random) via (Enum' DipType)

data WordsVC = WordsVC {
    vowels     :: [ByteString],
    consonants :: [ByteString]
} deriving stock (Show)

getOptions :: DipType -> WordsVC -> [ByteString]
getOptions Vowel = vowels
getOptions Consonant = consonants

flipType :: DipType -> DipType
flipType Vowel = Consonant
flipType Consonant = Vowel

instance FromJSON ByteString where
    parseJSON (String a) = pure (encodeUtf8 a)
    parseJSON a = typeMismatch "String" a

instance FromJSON WordsVC where
    parseJSON (Array [vs, cs]) = WordsVC <$> parseJSON vs <*> parseJSON cs
    parseJSON other = typeMismatch "Array" other

data WordData = WordData {
    start  :: WordsVC,
    middle :: WordsVC,
    end    :: WordsVC
} deriving stock (Show, Generic)
    deriving (FromJSON) via Generically WordData

-- modify and return!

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
            nextLetter <- uniform $ getOptions curType (middle wordData)
            modify (first (<> nextLetter))
        modify (second flipType)
        curType <- gets snd
        lastDip <- uniform $ getOptions curType (end wordData)
        modify (first (<> lastDip))
    pure word

main ∷ IO ()
main = do
    mWordData <- decodeFileStrict' "lang/en_GB.json" :: IO (Maybe WordData)
    case mWordData of
        Nothing -> putStrLn "Can't find it."
        Just wordData -> do
            word <- genWord wordData
            BS.putStrLn word
            
