{-# LANGUAGE GHC2024, UnicodeSyntax #-}

-- We should be able to get frob3 of 3 numbers by calculating the first run of min(x, y, z) for which they can all be made, then subtracting 1. 
module Main (main) where

main ∷ IO ()
main = pure ()

frob3 :: Int -> Int -> Int -> Maybe Int
frob3 a b c
    | gcd a b == 1 || gcd b c == 1 || gcd a c == 1 = Just $ getFrob3 a b c
    | otherwise = Nothing
    where
        getFrob3 :: Int -> Int -> Int -> Int
        -- we need to get a (continuous) sequence from n to n + min(a, b, c...) and then we'll know we'll be able to go as far as we like
        getFrob3 xs = undefined
        -- start incrementing and calculating whether we can get this number by any (for now naive) sum of any number of a1, a2, etc
        allTotals = take 100 $ [ n1 * a + n2 * b + n3 * c | n1 <- [1..], n2 <- [1..], n3 <- [1..]]