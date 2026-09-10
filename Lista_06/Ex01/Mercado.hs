module Mercado where

type Nome = String
type Preco = Int
type CodigoBarra = Int
type BancoDeDados = [(CodigoBarra, Nome, Preco)]

bd :: BancoDeDados
bd = [
    (1001, "Refrigerante", 450),
    (1002, "Leite", 320),
    (1003, "Biscoito", 200),
    (1004, "Suco", 989),
    (1005, "Arroz", 345),
    (1006, "Feijao", 780)
  ]

buscarBdAux :: CodigoBarra -> BancoDeDados -> (Nome, Preco)
buscarBdAux bd [] = ("", 0)
buscarBdAux cod ((codigo, nome, preco) : resto)
  | cod == codigo = (nome, preco)
  | otherwise =  buscarBdAux cod resto

buscarBd :: CodigoBarra -> (Nome, Preco)
buscarBd codigo = buscarBdAux codigo bd 
