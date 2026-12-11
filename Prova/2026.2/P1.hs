-- QUESTÃO 1
f :: Int -> Int
f 0 = 5
f n = n + f (n - 3)

g :: Int -> Int
g 1 = 2
g n = 2 * g (n - 1)

h :: Int -> Int
h n = hAux n 0
  where
    hAux 0 acc = acc
    hAux n acc = hAux (n - 1) (acc + 2 * n)

resposta = f 9 + g 4 + h 2

{-

f 9 = 9 + f (9 - 3)
    = 9 + f 6
    = 9 + 6 + f (6 - 3)
    = 9 + 6 + f 3
    = 9 + 6 + 3 + f (3 - 3)
    = 9 + 6 + 3 + f 0
    = 9 + 6 + 3 + 5
    = 23

g 4 = 2 * g (4 - 1)
    = 2 * g 3
    = 2 * (2 * g (3 - 1))
    = 2 * (2 * g 2)
    = 2 * (2 * (2 * g (2 - 1)))
    = 2 * (2 * (2 * g 1))
    = 2 * (2 * (2 * 2))
    = 16

h 2 = hAux 2 0
    = hAux (2 - 1) (0 + 2 * 2)
    = hAux 1 4
    = hAux (1 - 1) (4 + 2 * 1)
    = hAux 0 6
    = 6

23 + 16 + 6 = 45

-}

-- QUESTÃO 2
numeros = [1, 2, 3, 4, 5]
valores = [10, 20, 30]

resultado = [n + v | n <- numeros, v <- valores, n + v > 25]

-- QUESTÃO 3
type Polinomio = [Double]

somarPolinomios :: Polinomio -> Polinomio -> Polinomio
somarPolinomios [] ys = ys
somarPolinomios xs [] = xs
somarPolinomios (x : xs) (y : ys) = (x + y) : somarPolinomios xs ys

-- QUESTÃO 4
type Jogo = (String, Int, String, Int)
type Campeonato = [Jogo]

jogosBrasileirao :: Campeonato
jogosBrasileirao =
  [ ("Bahia", 2, "Flamengo", 1)
  , ("Palmeiras", 1, "Bahia", 1)
  , ("Gremio", 3, "Bahia", 0)
  , ("Bahia", 1, "Vitoria", 0)
  , ("Corinthians", 0, "São Paulo", 2)
  , ("Vasco", 1, "Bahia", 2)
  , ("Bahia", 0, "Cruzeiro", 0)
  , ("Fluminense", 2, "Botafogo", 1)
  , ("Bahia", 1, "Internacional", 2)
  , ("Atletico-MG", 2, "Bahia", 2)
  ]

-- a
pontosDoJogo :: Jogo -> Int
pontosDoJogo (tm, gm, tv, gv)
  | tm == "Bahia" && gm > gv = 3
  | tv == "Bahia" && gv > gm = 3
  | (tm == "Bahia" || tv == "Bahia") && gm == gv = 1
  | otherwise = 0

-- b
pontosBahiaRecursivo :: Campeonato -> Int
pontosBahiaRecursivo [] = 0
pontosBahiaRecursivo (x : xs) = pontosDoJogo x + pontosBahiaRecursivo xs

-- c
saldoDoJogo :: Jogo -> Int
saldoDoJogo (tm, gm, tv, gv)
  | tm == "Bahia" = gm - gv
  | tv == "Bahia" = gv - gm
  | otherwise = 0

-- d
saldoBahiaRecursivo :: Campeonato -> Int
saldoBahiaRecursivo [] = 0
saldoBahiaRecursivo (x : xs) = saldoDoJogo x + saldoBahiaRecursivo xs

-- e
triunfoEmCasa :: Jogo -> Int
triunfoEmCasa (tm, gm, tv, gv)
  | tm == "Bahia" && gm > gv = 1
  | otherwise = 0

-- f
triunfoEmCasaRecursivo :: Campeonato -> Int
triunfoEmCasaRecursivo [] = 0
triunfoEmCasaRecursivo (x : xs) = triunfoEmCasa x + triunfoEmCasaRecursivo xs

-- QUESTÃO 5
f' :: Int -> Int -> Int
f' x y = x

main :: IO ()
main = print (f' 10 (1 `div` 0))

-- O programa imprime 10

-- QUESTÃO 6
quadrado :: Int -> Int
quadrado x = x * x

soma :: Int -> Int -> Int
soma x y = x + y

contador :: Int -> Int
contador x = x + 1

-- As três funções são puras, pois não possuem efeitos colaterais.

-- QUESTÃO 7

{-

a :: Float
a = 10.0 / 0.0                     -----------------> INFINITY

b :: Float
b = 0.0 / 0.0                      -----------------> NaN (Not a Number)

c :: Float
c = a + 5.0                        -----------------> INFINITY

d :: Float
d = b == b                         -----------------> FALSE

e :: Float
e = a > 1000.0                     -----------------> TRUE

-}

-- QUESTÃO 8
-- ([5..1] : []) ++ [[20,12..1]] ++ [[]] ++ []
-- ([] : []) ++ [[20,12,4]] ++ [[]] ++ []
-- [[]] ++ [[20,12,4]] ++ [[]] ++ []
-- [[], [20,12,4], []]
