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

-- Questão 1
buscarBdAux :: CodigoBarra -> BancoDeDados -> (Nome, Preco)
buscarBdAux bd [] = ("", 0)
buscarBdAux cod ((codigo, nome, preco) : resto)
  | cod == codigo = (nome, preco)
  | otherwise = buscarBdAux cod resto

-- Questão 2
buscarBd :: CodigoBarra -> (Nome, Preco)
buscarBd codigo = buscarBdAux codigo bd 

-- Questão 3
fazerConta :: [CodigoBarra] -> [(Nome, Preco)]
fazerConta [] = []
fazerConta (codigo : resto) = buscarBd codigo : fazerConta resto

-- Questão 4
dividir :: Int -> String
dividir valor
  | valor == 0 = show 0
  | otherwise  = show (valor `div` 100) ++ "."  ++ show (valor `mod` 100) 


-- Questão 5
repetir :: Int -> String -> String
repetir 0 _ = "" -- Only the 1st element matters to recursion
repetir x y = y ++ repetir(x - 1) y

-- Questão 6
tamanhoLinha :: Int
tamanhoLinha = 30

formatarLinha :: (Nome, Preco) -> String
formatarLinha (nome, preco) =
  nome ++ repetir qtdPontos "." ++ precoFormatado ++ "\n"
  where
  precoFormatado = dividir preco
  qtdPontos = tamanhoLinha - length nome - length precoFormatado

-- Questao 7
formatarLinhas :: [(Nome, Preco)] -> String
formatarLinhas [] = ""
formatarLinhas ((nome, preco) : resto) = formatarLinha (nome, preco) ++ formatarLinhas resto
