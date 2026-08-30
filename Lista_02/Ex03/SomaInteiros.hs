somaInteiros :: Int -> Int -> Int
somaInteiros a b
  | a > b     = 0
  | otherwise = a + somaInteiros (a + 1) b
