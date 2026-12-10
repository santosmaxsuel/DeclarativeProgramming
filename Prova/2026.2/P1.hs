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


