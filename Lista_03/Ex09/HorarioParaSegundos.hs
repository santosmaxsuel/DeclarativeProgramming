paraSegundos :: (Int, Int, Int) -> Int
paraSegundos (hora, minuto, segundo) = ((hora * 3600) + (minuto * 60) + segundo)
