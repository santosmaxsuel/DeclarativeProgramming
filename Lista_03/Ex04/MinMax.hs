minMax :: Int -> Int -> Int -> (Int, Int)
minMax a b c =
  (min a (min b c), max a (max b c))
