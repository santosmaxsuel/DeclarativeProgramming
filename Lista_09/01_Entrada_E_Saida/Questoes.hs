-- 01

main :: IO ()
main = do
  putStrLn "Digite seu nome: "
  nome <- getLine

  putStrLn "Digite sua idade: "
  idade <- readLn :: IO Int

  putStrLn ("Ola, " ++ nome ++ "! Voce tem " ++ show idade ++ " anos.")

-- 02
