somarAlgarismosInteiros :: Int -> Int
somarAlgarismosInteiros n = (n `div` 100) +
                            ((n `div` 10) `mod` 10) +
                            (n `mod` 10)
