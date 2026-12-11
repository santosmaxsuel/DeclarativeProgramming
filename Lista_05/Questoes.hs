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

-- 2. Implemente uma função de alta ordem polimórca myAll que verica se todos os elementos de uma lista satisfazem um predicado.
myAll :: (a -> Bool) -> [a] -> Bool
myAll p [] = True
myAll p (x : xs) = p x && myAll p xs

myAll2 :: (a -> Bool) -> [a] -> Bool
myAll2 p xs = foldr (\x acc -> p x && acc) True xs

-- 3. Crie as seguintes funções polimórcas:
-- (a) Inverter uma lista.
inverter :: [Int] -> [Int]
inverter [] = []
inverter (x : xs) = inverter xs ++ [x]

inverter2 :: [Int] -> [Int]
inverter2 xs = foldl (flip (:)) [] xs

-- (b) Remover o último elemento da lista.
removerUltimo :: [a] -> [a]
removerUltimo [] = []
removerUltimo [x] = []
removerUltimo (x : xs) = x : removerUltimo xs

-- (c) Obter o segundo elemento da lista.
obterSegundo :: [a] -> a
obterSegundo (_:x:_) = x
obterSegundo _ = error "Lista com menos de 2 elementos."

-- 4. Avalie cada uma das expressões:
-- (a) map odd [1,2,3,4,5]
{-

map odd [1,2,3,4,5]
[True, False, True, False, True]

-}

-- (b) filter odd [1,2,3,4,5]
{-

filter odd [1,2,3,4,5]
[1,3,5]

-}

-- (c) filter (7<) [1,3..15]
{-

filter (7<) [1,3..15]
filter (7<) [1,3,5,7,9,11,13,15]
[9,11,13,15]

-}

-- (d) map (7:) [[2,3],[1,5,3]]
{-

map (7:) [[2,3],[1,5,3]]
[7:[2,3], 7:[1,5,3]]
[[7,2,3], [7,1,5,3]]

-}

-- (e) map (:[]) [1..5]

{-

map (:[]) [1..5]
map (:[]) [1,2,3,4,5]
[1:[], 2:[], 3:[], 4:[], 5:[]]
[[1], [2], [3], [4], [5]]

-}

-- f) map succ (filter odd [1..20])

{-

map succ (filter odd [1..20])
map succ (filter odd [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20])
map succ [1,3,5,7,9,11,13,15,17,19]
[2,4,6,8,10,12,14,16,18,20]

-}

-- g) filter odd (map succ [1..20])

{-

filter odd (map succ [1..20])
filter odd (map succ [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20])
filter odd [2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21]
[3,5,7,9,11,13,15,17,19,21]

-}

-- h) foldr (-) 0 [8,7,6,5]

{-

foldr (-) 0 [8,7,6,5]
8 - (7 - (6 - (5 - 0)))
8 - (7 - (6 - (5)))
8 - (7 - (6 - 5))
8 - (7 - (1))
8 - (7 - 1)
8 - (6)
8 - 6
2

-}

-- i) foldl (-) 0 [8,7,6,5]

{-

foldl (-) 0 [8,7,6,5]
(((0 - 8) - 7) - 6) - 5
(((-8) - 7) - 6) - 5
((-8 - 7) - 6) - 5
((-15) - 6) - 5
(-15 - 6) - 5
(-21) - 5
-21 - 5
-26

-}

-- j) foldr ((++) . map (* 2)) [] [[1,2,3],[4,5,6],[7,8,9]]

{-

foldr ((++) . map (* 2)) [] [[1,2,3],[4,5,6],[7,8,9]]
foldr ((++)) [] [[2,4,6],[8,10,12],[14,16,18]]
[2,4,6,8,10,12,14,16,18]

-}

-- k) foldr ((++) . reverse) [] ["haskell", "java", "python"]

{-

foldr ((++) . reverse) [] ["haskell", "java", "python"]
foldr ((++)) [] ["lleksah", "avaj", "nohtyp"]
["lleksahavajnohtyp"]

-}

-- l) map (map (+2)) [[1,2],[3,4,5,6],[7,8]]

{-

map (map (+2)) [[1,2],[3,4,5,6],[7,8]]

[
  map (+2) [1,2],
  map (+2) [3,4,5,6],
  map (+2) [7,8]
]

[[3,4], [5,6,7,8], [9,10]]


-} 

-- 5. A função mapish recebe uma lista de funções e um único elemento x. Em seguida, ela retorna uma lista dos resultados da aplicação de cada função sobre x. Implemente a função mapish.
mapish :: [(a -> b)] -> a -> [b]
mapish fs x = map (\f -> f x) fs
