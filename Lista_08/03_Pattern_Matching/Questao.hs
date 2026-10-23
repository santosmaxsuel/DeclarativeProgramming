data Semaforo = Vermelho | Amarelo | Verde deriving (Show, Eq)

acao :: Semaforo -> String
acao Vermelho = "Pare"
acao Amarelo  = "Atencao"
acao Verde    = "Avancar"

main :: IO ()
main = do
  putStrLn ( acao Vermelho )
  putStrLn ( acao Amarelo )
  putStrLn ( acao Verde )
