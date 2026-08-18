todosDiferentes :: Int -> Int -> Int -> Bool
todosDiferentes a b c =
                if a /= b && a /= c && b /= c then True
                else False
