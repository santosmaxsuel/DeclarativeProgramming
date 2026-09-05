multiplica :: Integer -> Integer -> Integer
multiplica a b
  | b == 0 = 0
  | otherwise = a + multiplica a (b - 1)
