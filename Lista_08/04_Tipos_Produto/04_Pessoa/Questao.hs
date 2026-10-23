--   Pessoa ->  nome idade altura
data Pessoa = Pessoa String Int Double deriving (Show, Eq)

nome :: Pessoa -> String
nome (Pessoa n _ _) = n

idade :: Pessoa -> Int
idade (Pessoa _ i _) = i

altura :: Pessoa -> Double
altura (Pessoa _ _ a) = a

maiorDeIdade :: Pessoa -> Bool
maiorDeIdade pessoa = idade pessoa >= 18

pessoa1, pessoa2, pessoa3 :: Pessoa
pessoa1 = Pessoa "Ana" 17 1.62
pessoa2 = Pessoa "Bruno" 21 1.78
pessoa3 = Pessoa "Carla" 35 1.68

main :: IO ()
main = do
  print ( nome pessoa1 )
  print ( idade pessoa2 )
  print ( maiorDeIdade pessoa1 )
  print ( maiorDeIdade pessoa3 )
