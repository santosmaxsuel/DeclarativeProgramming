zipWithFunc :: (a -> b -> c) -> [a] -> [b] -> [c]
zipWithFunc _ _ [] = []
zipWithFunc _ [] _ = []
zipWithFunc f (x : xs) (y : ys) = f x y : zipWithFunc f xs ys
