somarHoras :: (Int, Int, Int) -> (Int, Int, Int) -> (Int, Int, Int)
somarHoras (a, b, c) (x, y, z) =
  (horas, minutos, segundos)
  where
    total = ((a + x) * 3600) + ((b + y) * 60) + (c + z)
    horas = total `div` 3600
    resto = total `mod` 3600
    minutos = resto `div` 60
    segundos = resto `mod` 60 
