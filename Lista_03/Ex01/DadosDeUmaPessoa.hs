nome :: (String, Int, Float) -> String
nome (n, _, _) = n

idade :: (String, Int, Float) -> Int
idade (_, i, _) = i

altura :: (String, Int, Float) -> Float
altura (_, _, a) = a
