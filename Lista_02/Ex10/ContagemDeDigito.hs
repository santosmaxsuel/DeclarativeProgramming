contaDigito :: Integer -> Integer -> Integer
contaDigito k n
  | n == 0 = 0
  | n `mod` 10 == k = 1 + contaDigito k (n `div` 10) -- Retorna 1 se encontrar o valor
  | otherwise = contaDigito k (n `div` 10)           -- Não soma, pois não encontrou o valor
