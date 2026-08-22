posNegNul :: Int -> String
posNegNul valor = if valor < 0 then "Negativo"
                  else if valor > 0 then "Positivo"
                  else "Nulo"
