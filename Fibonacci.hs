-- ISC License
--
-- Copyright (c) 2026 Stephen Seo
--
-- Permission to use, copy, modify, and/or distribute this software for any
-- purpose with or without fee is hereby granted, provided that the above
-- copyright notice and this permission notice appear in all copies.
--
-- THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES WITH
-- REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF MERCHANTABILITY
-- AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY SPECIAL, DIRECT,
-- INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES WHATSOEVER RESULTING FROM
-- LOSS OF USE, DATA OR PROFITS, WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE OR
-- OTHER TORTIOUS ACTION, ARISING OUT OF OR IN CONNECTION WITH THE USE OR
-- PERFORMANCE OF THIS SOFTWARE.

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
