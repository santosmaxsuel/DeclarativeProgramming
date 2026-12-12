-- (nome, preco, quantidade)
produtos :: [(String, Float, Int)]
produtos =
  [
    ("Teclado", 120.0, 10),
    ("Mouse", 80.0, 15),
    ("Monitor", 900.0, 5),
    ("Notebook", 3500.0, 3),
    ("Headset", 250.0, 8),
    ("Webcam", 300.0, 6)
  ]

nomeDosProdutos :: [(String, Float, Int)] -> [String]
nomeDosProdutos lista = map (\(nome, _, _) -> nome) lista

maioresQueTrezentos :: [(String, Float, Int)] -> [(String, Float)]
maioresQueTrezentos lista = map (\(produto, preco, _) -> (produto, preco))
                            (filter (\(_, preco, _) -> preco > 300.0) lista)

valorTotalEstoque :: [(String, Float, Int)] -> Float
valorTotalEstoque lista = foldr (\(_, preco, estoque) acumulador -> acumulador + (preco * fromIntegral estoque)) 0 lista

valorTotalEstoqueSuperior300 :: [(String, Float, Int)] -> Float
valorTotalEstoqueSuperior300 lista = foldr (+) 0
                                     (map (\(_, preco, estoque) -> preco * fromIntegral estoque)
                                     (filter (\(_, preco, _) -> preco > 300) lista))

