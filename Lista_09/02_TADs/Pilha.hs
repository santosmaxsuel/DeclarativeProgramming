type Pilha = [Int]

criarPilha :: Pilha
criarPilha = []

vazia :: Pilha -> Bool
vazia p = null p

empilhar :: Int -> Pilha -> Pilha
empilhar x p = x : p

desempilhar :: Pilha -> Pilha
desempilhar [] = []
desempilhar (_ : xs) = xs

topo :: Pilha -> Maybe Int
topo [] = Nothing
topo (x : _) = Just x

main :: IO ()
main = do
  let p0 = criarPilha
  print (vazia p0)

  let p1 = empilhar 10 p0
  let p2 = empilhar 20 p1
  let p3 = empilhar 30 p2

  print p3
  print (topo p3)

  let p4 = desempilhar p3
  print p4
  print (topo p4)

  let p5 = desempilhar p4
  let p6 = desempilhar p5

  print p6
  print (vazia p6)
  print (topo p6)  
