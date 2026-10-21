mapish :: [a -> b] -> a -> [b]
mapish fs x = map (\f -> f x) fs
