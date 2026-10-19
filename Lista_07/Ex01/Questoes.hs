-- A
dobrarInteiro :: [Int] -> [Int]
dobrarInteiro xs = map (*2) xs

-- B
numerosPares :: [Int] -> [Int]
numerosPares xs = filter even xs

-- C
somarLista :: [Int] -> Int
somarLista xs = foldl (+) 0 xs

-- D
produtoLista :: [Int] -> Int
produtoLista xs = foldl (*) 1 xs

-- foldl funcao acumuladorInicial lista
