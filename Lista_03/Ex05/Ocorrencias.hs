maxOcorre :: Int -> Int -> Int -> (Int, Int)
maxOcorre a b c =
  (maior, ocorrencias)
  where
    maior = max a (max b c)
    ocorrencias =
      (if a == maior then 1 else 0) +
      (if b == maior then 1 else 0) +
      (if c == maior then 1 else 0)
