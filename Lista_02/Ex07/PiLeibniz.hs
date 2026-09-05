aproxPi :: Integer -> Double
aproxPi 0 = 0
aproxPi k = 4 * fromIntegral ((-1) ^ (k - 1)) / fromIntegral (2 * (k - 1) + 1) + aproxPi(k - 1)
