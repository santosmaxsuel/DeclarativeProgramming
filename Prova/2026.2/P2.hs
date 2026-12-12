-- QUESTÃO 1
data Arv a = Vazia | No a (Arv a) (Arv a)

foldtree :: (a -> b -> b -> b) -> b -> Arv a -> b
foldtree f acc Vazia = acc
foldtree f acc (No x esq dir) = f x (foldtree f acc esq) (foldtree f acc dir)

-- QUESTÃO 5
cidades :: [(String, String, Bool, Int)]
cidades =
    [ ("Salvador", "BA", True, 2418000)
    , ("Feira de Santana", "BA", False, 616000)
    , ("Vitoria da Conquista", "BA", False, 371000)
    , ("Itabuna", "BA", False, 186000)
    , ("Sao Paulo", "SP", True, 11450000)
    , ("Campinas", "SP", False, 1139000)
    , ("Rio de Janeiro", "RJ", True, 6211000)
    , ("Niteroi", "RJ", False, 481000)
    , ("Aracaju", "SE", True, 603000)
    , ("Itabaiana", "SE", False, 103000)
    ]

populacaoBahia :: [(String, String, Bool, Int)] -> Int
populacaoBahia = foldr (+) 0
                 . map (\(_,_,_, populacao) -> populacao)
                 . filter (\(_,estado,_,_) -> estado == "BA")
