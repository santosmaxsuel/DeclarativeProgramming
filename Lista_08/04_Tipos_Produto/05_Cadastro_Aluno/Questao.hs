-- Aluno -> nome, matricula, primeira nota, segunda nota
data Aluno = Aluno String Int Double Double

media :: Aluno -> Double
media (Aluno _ _ x y) = (x + y) / 2

aprovado :: Aluno -> Bool
aprovado aluno = media aluno >= 7.0

situacao :: Aluno -> String
situacao aluno
  | aprovado aluno = "Aprovado"
  | otherwise = "Reprovado" 

aluno1, aluno2, aluno3 :: Aluno
aluno1 = Aluno "Marina" 2025001 8.0 9.0
aluno2 = Aluno "Pedro" 2025002 6.0 7.0
aluno3 = Aluno "Joao" 2025003 3.5 5.0

main :: IO ()
main = do
  print ( media aluno1    )    -- 8.5
  print ( situacao aluno1 )    -- "Aprovado"
  print ( media aluno2    )    -- 6.5
  print ( situacao aluno2 )    -- "Reprovado"
  print ( situacao aluno3 )    -- "Reprovado"
