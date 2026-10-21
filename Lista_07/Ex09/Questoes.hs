meuTakeWhile :: (a -> Bool) -> [a] -> [a]
meuTakeWhile _ [] = []
meuTakeWhile p (x : xs)
  | p x = x : meuTakeWhile p xs
  | otherwise = []

meuDropWhile :: (a -> Bool) -> [a] -> [a]
meuDropWhile _ [] = []
meuDropWhile p (x : xs)
  | p x = meuDropWhile p xs
  | otherwise = x : xs
