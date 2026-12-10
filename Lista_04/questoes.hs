-- ------------------------------------------------
-- Questao 1
-- ------------------------------------------------

vazia :: [a] -> Bool
vazia [] = True
vazia _ = False

-- ------------------------------------------------
-- Questao 2
-- ------------------------------------------------

meuLength :: [a] -> Int
meuLength [] = 0
meuLength (_ : resto) = 1 + meuLength resto

-- ------------------------------------------------
-- Questao 3
-- ------------------------------------------------

meuSum :: Num a => [a] -> a
meuSum [] = 0
meuSum (x : y) = x + meuSum y

-- ------------------------------------------------
-- Questao 4 A
-- ------------------------------------------------

maior :: [Int] -> Int
maior [x] = x
maior (x : xs) = max x (maior xs)

-- ------------------------------------------------
-- Questao 4 B
-- ------------------------------------------------

maior2 :: [Int] -> Int
maior2 [x] = x
maior2 (x : xs)
  | x > maior xs = x
  | otherwise    = maior xs

-- ------------------------------------------------
-- Questao 5
-- ------------------------------------------------

dobrar :: [Int] -> [Int]
dobrar [] = []
dobrar (x : xs) = (x * 2) : dobrar xs

-- ------------------------------------------------
-- Questao 6
-- ------------------------------------------------

somarListas :: [Int] -> [Int] -> [Int]
somarListas [] _ = []
somarListas _ [] = []
somarListas (x : xs) (y : ys) = (x + y) : somarListas xs ys

-- ------------------------------------------------
-- Questao 7
-- ------------------------------------------------

intercalar :: [Int] -> [Int] -> [Int]
intercalar [] ys = ys
intercalar xs [] = xs
intercalar (x : xs) (y : ys) = x : y : intercalar xs ys

-- ------------------------------------------------
-- Questao 8
-- ------------------------------------------------

quadradoImpares :: Int -> [Int]
quadradoImpares n = [x ^ 2 | x <- [1 .. n], odd x]

-- ------------------------------------------------
-- ------------------------------------------------
-- ------------------------------------------------

vendas :: [(String, String, Int)]
vendas = [("SP", "São Paulo", 100),
          ("RJ", "Rio de Janeiro", 50),
          ("SP", "Campinas", 30),
          ("RJ", "Petrópolis", 70)]

quantidadeVendidaEstado :: String -> [(String, String, Int)] -> Int
quantidadeVendidaEstado _ [] = 0
quantidadeVendidaEstado estado ((e, c, quant) : resto)
  | estado == e = quant + quantidadeVendidaEstado estado resto
  | otherwise   = quantidadeVendidaEstado estado resto

quantidadeTotalVendida :: [(String, String, Int)] -> Int
quantidadeTotalVendida [] = 0
quantidadeTotalVendida ((estado, cidade, quantidade) : resto) = quantidade + quantidadeTotalVendida resto

cidadesNoEstado :: String -> [(String, String, Int)] -> [String]
cidadesNoEstado _ [] = []
cidadesNoEstado estado ((e, cidade, qtd) : resto)
  | estado == e = cidade : cidadesNoEstado estado resto
  | otherwise   = cidadesNoEstado estado resto

-- ------------------------------------------------
-- Questao 11
-- ------------------------------------------------
quantosImpares :: [Int] -> Int
quantosImpares [] = 0
quantosImpares (x : xs)
  | odd x = 1 + quantosImpares xs
  | otherwise = quantosImpares xs

quantosImparesAltaOrdem :: [Int] -> Int
quantosImparesAltaOrdem xs = length(filter odd xs) -- Filtra os impares e retorna o tamanho da lista com os impares

-- ------------------------------------------------
-- Questao 12
-- ------------------------------------------------
pares :: [Int] -> [Int]
pares [] = []
pares (x : xs)
  | even x = x : pares xs
  | otherwise = pares xs

-- ------------------------------------------------
-- Questao 13
-- ------------------------------------------------
impares :: [Int] -> [Int]
impares [] = []
impares (x : xs)
  | odd x = x : impares xs
  | otherwise = impares xs

-- ------------------------------------------------
-- Questao 14
-- ------------------------------------------------
maior3 :: [Int] -> Int
maior3 [] = error "Lista Vazia"
maior3 [x] = x
maior3 (x : xs)
  | x > m = x
  | otherwise = m
  where m = maior3 xs

-- ------------------------------------------------
-- Questao 14
-- ------------------------------------------------
menor3 :: [Int] -> Int
menor3 [] = error "Lista Vazia"
menor3 [x] = x
menor3 (x : xs)
  | x < m = x
  | otherwise = m
  where m = menor3 xs

-- ------------------------------------------------
-- Questao 15
-- ------------------------------------------------
maiorMenor :: [Int] -> (Int, Int)
maiorMenor xs = (maior3 xs, menor3 xs)

maiorMenor2 :: [Int] -> (Int, Int)
maiorMenor2 [] = error "Lista Vazia"
maiorMenor2 [x] = (x, x)
maiorMenor2 (x : xs) = (max x a, min x b) where (a , b) = maiorMenor2 xs

-- ------------------------------------------------
-- Questao 17
-- ------------------------------------------------
produtoLista :: [Int] -> Int
produtoLista [] = 1
produtoLista (head : tail) = head * produtoLista tail

-- ------------------------------------------------
-- Questao 18
-- ------------------------------------------------
maioresQue :: Int -> [Int] -> Int
maioresQue n [] = 0
maioresQue n (head : tail)
  | n > head = 1 + maioresQue n tail
  | otherwise = maioresQue n tail

-- ------------------------------------------------
-- Questao 37
-- ------------------------------------------------
quadradosPares :: [Int]
quadradosPares = [x ^ 2 | x <- [1..20], even x]

-- ------------------------------------------------
-- Questao 38
-- ------------------------------------------------
listaImpares :: [Int]
listaImpares = [x | x <- [1..50], odd x]

-- ------------------------------------------------
-- Questao 39
-- ------------------------------------------------
multiplosDe3 :: [Int]
multiplosDe3 = [x | x <- [1..100], x `mod` 3 == 0]

-- ------------------------------------------------
-- Questao 40
-- ------------------------------------------------
multiplos3e5 :: [Int]
multiplos3e5 = [x | x <- [1..100], x `mod` 3 == 0 && x `mod` 5 == 0]
