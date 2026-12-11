-- QUESTÃO 1
data Arv a = Vazia | No a (Arv a) (Arv a)

foldtree :: (a -> b -> b -> b) -> b -> Arv a -> b
foldtree f acc Vazia = acc
foldtree f acc (No x esq dir) = f x (foldtree f acc esq) (foldtree f acc dir)

-- QUESTÃO 2

