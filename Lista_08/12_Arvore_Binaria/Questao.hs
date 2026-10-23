data Arvore = Folha Int | No Int Arvore Arvore deriving (Show, Eq)

quantidadeDeNos :: Arvore -> Int
quantidadeDeNos (Folha _) = 1
quantidadeDeNos (No _ esq dir) = 1 + quantidadeDeNos esq + quantidadeDeNos dir

somaNos :: Arvore -> Int
somaNos (Folha valor) = valor
somaNos (No valor esq dir) = valor + somaNos esq + somaNos dir

altura :: Arvore -> Int
altura (Folha _) = 1
altura (No _ esq dir) = 1 + max (altura esq) (altura dir)

pertence :: Int -> Arvore -> Bool
pertence procurado (Folha valor) = procurado == valor
pertence procurado (No valor esq dir) =
  procurado == valor
  || pertence procurado esq
  || pertence procurado dir

arvoreExemplo :: Arvore
arvoreExemplo = No 10 (Folha 5) (No 20 (Folha 15) (Folha 30))

main :: IO ()
main = do
    print ( quantidadeDeNos arvoreExemplo ) -- 5
    print ( somaNos arvoreExemplo         ) -- 80
    print ( altura arvoreExemplo          ) -- 3
    print ( pertence 15 arvoreExemplo     ) -- True
    print ( pertence 99 arvoreExemplo     ) -- False
