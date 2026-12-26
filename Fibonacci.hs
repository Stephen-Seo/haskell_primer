module Fibonacci
( fibonacci )
where

populate_fibonacci :: [Integer] -> [Integer]
populate_fibonacci x = reverse $ (scanl1 (+) (reverse x) !! 1) : reverse x

fibonacci_helper :: [Integer] -> Integer -> [Integer]
fibonacci_helper cached x
    | x == 0        = []
    | x == 1        = [0]
    | x == 2        = [0, 1]
    | x > list_len  = fibonacci_helper (populate_fibonacci cached) x
    | otherwise     = cached
    where list_len  = toInteger $ length cached

fibonacci :: Integer -> [Integer]
fibonacci x = fibonacci_helper [0, 1] x
