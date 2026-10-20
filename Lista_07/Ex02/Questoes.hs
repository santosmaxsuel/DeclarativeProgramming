myAll :: (a -> Bool) -> [a] -> Bool
myAll p xs = foldr(\x acc -> p x && acc) True xs
