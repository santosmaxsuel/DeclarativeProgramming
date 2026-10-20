inverterLista :: [a] -> [a]
inverterLista xs = reverse xs

removerUltimo :: [a] -> [a]
removerUltimo xs = init xs

obterSegundo :: [a] -> a
obterSegundo xs = head (tail xs)
