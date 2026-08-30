somaDigitos :: Int -> Int
somaDigitos n
  | n == 0    = 0
  | otherwise = (n `mod` 10) + somaDigitos(n `div` 10)

