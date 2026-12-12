-- (nome, preco, quantidade)
produtos :: [(String, Float, Int)]
produtos =
  [
    ("Teclado", 120.0, 10),
    ("Mouse", 80.0, 15),
    ("Monitos", 900.0, 5),
    ("Notebook", 3500.0, 3),
    ("Headset", 250.0, 8),
    ("Webcam", 300.0, 6)
  ]

nomeDosProdutos :: [(String, Float, Int)] -> [String]
nomeDosProdutos lista = map (\(nome, _, _) -> nome) lista

