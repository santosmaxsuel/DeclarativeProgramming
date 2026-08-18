menorTres :: Int -> Int -> Int -> Int
menorTres a b c =
          if a <= b && a <= c then a
          else if b <= a && b <= c then b
          else c 
