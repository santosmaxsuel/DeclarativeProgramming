alunos :: [(String, Int, Float)]
alunos =
  [
--  ("nome"      idade, nota)
    ("Ana",      20,    8.5),
    ("Bruno",    21,    6.0),
    ("Carlos",   19,    7.5),
    ("Daniela",  22,    9.0),
    ("Eva",      20,    5.5),
    ("Felipe",   23,    8.0),
    ("Gabrela",  21,    9.5),
    ("Henrique", 24,    4.5),
    ("Isabela",  20,    7.0),
    ("Joao",     22,    6.5)
  ]

-------
-- A --
-------
-- map (\(nome, _, _) -> nome) alunos
nomeAlunos :: [(String, Int, Float)] -> [String]
nomeAlunos xs = map (\(nome, _, _) -> nome) xs

-------
-- B --
-------
-- map (\(_, _, nota) -> nota) xs
notasAlunos :: [(String, Int, Float)] -> [Float]
notasAlunos xs = map (\(_, _, nota) -> nota) xs

-------
-- C --
-------


-------
-- D --
-------


-------
-- E --
-------


-------
-- F --
-------


-------
-- G --
-------


-------
-- H --
-------


-------
-- I --
-------


-------
-- J --
-------


-------
-- K --
-------


-------
-- L --
-------


-------
-- M --
-------


-------
-- N --
-------
