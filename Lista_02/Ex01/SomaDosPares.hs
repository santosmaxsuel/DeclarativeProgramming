somaPares :: Int -> Int
somaPares n
          | n == 0         = 0                     -- Caso zero    
          | n `mod` 2 == 0 = n + somaPares (n - 2) -- Caso par  
          | otherwise      = somaPares (n - 1)     -- Caso impar
