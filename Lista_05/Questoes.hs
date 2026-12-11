-- 1. Utilizando funções de alta ordem map, foldl, foldr e filter:
-- (a) Crie uma função que dobre cada elemento de uma lista de inteiros
dobrar :: [Int] -> [Int]
dobrar xs = map (*2) xs

-- (b) Escreva uma função para obter apenas os números pares de uma lista de inteiros
pares :: [Int] -> [Int]
pares xs = filter even xs

-- (c) Somar todos os elementos de uma lista de inteiros
somar :: [Int] -> Int
somar xs = foldl (+) 0 xs 

-- (d) Calcular o produto de todos os elementos de uma lista.
produto :: [Int] -> Int
produto xs = foldr(*) 1 xs
