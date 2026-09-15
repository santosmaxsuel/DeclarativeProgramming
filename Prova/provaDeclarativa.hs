-- ----------------------------------------------
-- DADOS
-- ----------------------------------------------

type Nome = String
type Nota = Float
type Aluno = (Nome, [Nota])
type Turma = [Aluno]

turma :: Turma
turma =[ ("Ana",   [7.0, 8.5, 9.0 ] )
       , ("Bruno", [5.0, 6.0, 5.5 ] )
       , ("Clara", [9.0, 9.5, 10.0] )
       , ("Diego", [4.0, 5.0, 3.5 ] ) ]

-- ----------------------------------------------
-- QUESTAO 1
-- ----------------------------------------------

media :: Aluno -> Float
media (nome, notas) = calcularMedia notas

calcularMedia :: [Float] -> Float
calcularMedia [] = 0
calcularMedia [a, b, c] = (a + b + c) / 3.0

-- ----------------------------------------------
-- QUESTAO 2
-- ----------------------------------------------

aprovados :: Turma -> [Nome]
aprovados [] = []
aprovados ((nome , notas) : resto)
  | calcularMedia notas >= 7 = nome : aprovados resto
  | otherwise                = aprovados resto

-- ----------------------------------------------
-- QUESTAO 3
-- ----------------------------------------------

reprovados :: Turma -> [Nome]
reprovados [] = []
reprovados ((nome , notas) : resto) = [nome | (nome, notas) <- turma, calcularMedia notas < 7]

-- ----------------------------------------------
-- QUESTAO 4
-- ----------------------------------------------

-- somaFGH (0 +++ 1 +++ 2)
-- somaFGH (0 +++ (1 +++ 2))
-- somaFGH (0 +++ (3))
-- somaFGH (0 +++ (1 +++ 3))
-- somaFGH (0 + (1 + (2 +++ 3)))
-- somaFGH (0 + (1 + (2 + (3))))
-- somaFGH (0 + 1 + 2 + 3)
-- somaFGH 6

-- f' 6 = 6 + 5 + 4 + 3 + 2 + 1 = 21
-- g' 6 = 6 + 4 + 2 = 12
-- h' 6 = 5 + 3 + 1 = 9

-- f' 6 + g' 6 + h' 6 = 21 + 12 + 9 = 42

-- ----------------------------------------------
-- QUESTAO 5
-- ----------------------------------------------

-- concatFG [4,1,3,2] = f [4,1,3,2] ++ g [4,1,3,2]
-- f [4,1,3,2] = [1,2,3,4]
-- g [4,1,3,2] = [2,3,1,4]
-- [1,2,3,4] ++ [2,3,1,4] = [1,2,3,4,2,3,1,4]

-- ----------------------------------------------
-- QUESTAO 6
-- ----------------------------------------------

expr = [ [y | y <- [1 .. x], even y] | x <- [1 .. 6]]

-- [ [], [2], [2], [2,4], [2,4], [2,4,6] ]

-- ----------------------------------------------
-- QUESTAO 7
-- ----------------------------------------------

type Lugar   = (Int, Int)
type Dupla   = (Lugar, Int)
type Plateia = [Dupla] 

plateia :: Plateia
plateia = [ ((1,1), 1)
          , ((1,2), 0)
          , ((1,3), 1)
          , ((2,1), 0) ]

-- PLATEIA : [(Int, Int), Int] 
totalOcup :: Plateia -> Int
totalOcup [] = 0
totalOcup ((lugar, situacao) : resto)
  | situacao == 1 = 1 + totalOcup resto
  | otherwise     = totalOcup resto


-- ----------------------------------------------
-- QUESTAO 8
-- ----------------------------------------------

estaLivre :: Lugar -> Plateia -> Bool
estaLivre _ [] = False
estaLivre lugar ((l, situacao) : resto)
  | lugar == l = situacao == 0
  | otherwise  = estaLivre lugar resto
