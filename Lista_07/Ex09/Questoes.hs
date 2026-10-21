meuTakeWhile :: (a -> Bool) -> [a] -> [a]
meuTakeWhile _ [] = []
meuTakeWhile p (x : xs)
  | p x = x : meuTakeWhile p xs
  | otherwise = []
