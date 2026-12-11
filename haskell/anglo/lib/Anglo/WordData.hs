{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE DerivingVia #-}
{-# LANGUAGE OverloadedLists #-}
{-# OPTIONS_GHC -Wno-orphans #-}

module Anglo.WordData where

import Anglo.Random
import Control.Monad.Random
import Data.Aeson
import Data.Aeson.Types
import Data.ByteString.Char8 (ByteString)
import Data.Text.Encoding as TE
import GHC.Generics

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