import Data.List (sortBy) -- minhaOrdenacao2

-----------------------------------------------------------

minhaOrdenacao :: (a -> a -> Ordering) -> [a] -> [a]
minhaOrdenacao _ [] = []
minhaOrdenacao comp (x : xs) =
  inserir x (minhaOrdenacao comp xs)
  where
    inserir x [] = [x]
    inserir x (y : ys)
      | comp x y /=  GT = x : y : ys
      | otherwise = y : inserir x ys

------------------------------------------------------------

minhaOrdenacao2 :: (a -> a -> Ordering) -> [a] -> [a]
minhaOrdenacao2 f xs = sortBy f xs
