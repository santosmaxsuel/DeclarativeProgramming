-- 01

main :: IO ()
main = do
  putStrLn "Digite seu nome: "
  nome <- getLine

  putStrLn "Digite sua idade: "
  idade <- readLn :: IO Int

  putStrLn ("Ola, " ++ nome ++ "! Voce tem " ++ show idade ++ " anos.")

-- 02
soma :: Int -> Int -> Int
soma a b = a + b

subtracao :: Int -> Int -> Int
subtracao a b = a - b

produto :: Int -> Int -> Int
produto a b = a * b

divisaoInteira :: Int -> Int -> Int
divisaoInteira a b = div a b

operacoes :: IO ()
operacoes = do
  putStrLn "Digite o primeiro valor: "
  a <- readLn

  putStrLn "Digite o segundo valor: "
  b <- readLn

  putStrLn ("Soma: " ++ show (soma a b))
  putStrLn ("Subtracao: " ++ show (subtracao a b))
  putStrLn ("Produto: " ++ show (produto a b))

  if b /= 0
    then putStrLn ("Divisao Inteira: " ++ show (divisaoInteira a b))
    else putStrLn ("Nao eh possivel dividir por zero.")

