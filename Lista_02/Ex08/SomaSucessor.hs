sucessor :: Integer  -> Integer
sucessor n = n + 1

soma :: Integer -> Integer -> Integer
soma a b
  | b == 0 = a
  | otherwise = soma(sucessor a) (b - 1) 
