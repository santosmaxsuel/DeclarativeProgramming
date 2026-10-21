alunos :: [(String, Int, Float)]
alunos =
  [
--  ("nome"       idade, nota)
    ("Ana",       20,    8.5),
    ("Bruno",     21,    6.0),
    ("Carlos",    19,    7.5),
    ("Daniela",   22,    9.0),
    ("Eva",       20,    5.5),
    ("Felipe",    23,    8.0),
    ("Gabriela",  21,    9.5),
    ("Henrique",  24,    4.5),
    ("Isabela",   20,    7.0),
    ("Joao",      22,    6.5)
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
-- map (\(_, _, nota) -> nota) alunos
notasAlunos :: [(String, Int, Float)] -> [Float]
notasAlunos xs = map (\(_, _, nota) -> nota) xs

-------
-- C --
-------
-- map (\(_, idade, _) -> idade) alunos
idadesAluno :: [(String, Int, Float)] -> [Int]
idadesAluno xs = map (\(_, idade, _) -> idade) xs

-------
-- D --
-------
-- map (\(_, _, nota) -> min 10.0 (nota + 0.5)) alunos
aumentarNotas :: [(String, Int, Float)] -> [Float]
aumentarNotas xs = map (\(_, _, nota) -> min 10.0 (nota + 0.5)) xs

-------
-- E --
-------
-- filter (\(_, _, nota) -> nota >= 7) alunos
notaMaiorIgualSete :: [(String, Int, Float)] -> [(String, Int, Float)]
notaMaiorIgualSete xs = filter (\(_, _, nota) -> nota >= 7.0) xs

-------
-- F --
-------
-- filter (\(_, idade, _) -> idade > 20) alunos
maiorDeVinte :: [(String, Int, Float)] -> [(String, Int)]
maiorDeVinte xs = map (\(nome, idade, _) -> (nome, idade)) (filter (\(_, idade, _) -> idade > 20) xs) 

-------
-- G --
-------
-- filter (\(_, _, nota) -> nota >= 6.0 && nota <= 8.0)
notaEntreSeisOito :: [(String, Int, Float)] -> [(String, Float)]
notaEntreSeisOito xs = map (\(nome, _, nota) -> (nome, nota)) (filter (\(_, _, nota) -> nota >= 6.0 && nota <= 8.0) xs) 

-------
-- H --
-------
-- filter (\(_, _, nota) -> nota < 7) alunos
alunosReprovados :: [(String, Int, Float)] -> [(String)]
alunosReprovados lista = map (\(nome, _, _) -> nome) (filter (\(_, _, nota) -> nota < 7) lista)

-------
-- I --
-------
-- filter (\(_, _, nota) -> nota >= 7) alunos
alunosAprovados :: [(String, Int, Float)] -> [(String)]
alunosAprovados lista = map (\(nome, _, _) -> nome) (filter (\(_, _, nota) -> nota >= 7) lista)

-------
-- J --
-------
-- filter (\(_, _, nota) -> nota >= 8) alunos
notaMaiorIgualOito :: [(String, Int, Float)] -> [(String)]
notaMaiorIgualOito lista = map (\(nome, _, _) -> nome) (filter (\(_, _, nota) -> nota >= 8) lista)

-------
-- K --
-------
-- filter (\(_, _, nota) -> nota >= 7) lista
nomeNotaAprovados :: [(String, Int, Float)] -> [(String, Float)]
nomeNotaAprovados lista = map (\(nome, _, nota) -> (nome, nota)) (filter (\(_, _, nota) -> nota >= 7) lista)

-------
-- L --
-------
-- foldr (\(_, _, nota) acumulador -> nota + acumulador) 0 lista
somaDasNota :: [(String, Int, Float)] -> Float
somaDasNota lista = foldr (\(_, _, nota) acumulador -> nota + acumulador) 0 lista

-------
-- M --
-------
-- foldr (\(_, idade, _) acumulador -> idade + acumulador) 0 lista
somaDasIdades :: [(String, Int, Float)] -> Int
somaDasIdades lista = foldr (\(_, idade, _) acumulador -> idade + acumulador) 0 lista


-------
-- N --
-------
-- foldr (\_ acc -> acc + 1) 0 lista
quantidadeAlunos :: [(String, Int, Float)] -> Int
quantidadeAlunos lista = foldr (\_ acc -> acc + 1) 0 lista
