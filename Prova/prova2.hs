--import Data.Char (toUpper)

--data Expr = Val Int | Soma Expr Expr | Mult Expr Expr deriving (Show, Eq)

--exemplo :: Expr
--exemplo = Soma (Val 3) (Mult (Val 2) (Val 4))

--evalExpr :: Expr -> Int
--evalExpr (Val n) = n
--evalExpr (Soma exp1 exp2) = evalExpr exp1 + evalExpr exp2
--evalExpr (Mult exp1 exp2) = evalExpr exp1 * evalExpr exp2 

--main :: IO ()
--main = converterArquivo "entrada.txt" "saida.txt"

--converterArquivo :: FilePath -> FilePath -> IO ()
--converterArquivo entrada saida = do
  --conteudo <- readFile entrada
  --let resultado = map toUpper conteudo
  --writeFile saida resultado

--class Descritivel a where
  --descricao :: a -> String

--data Produto = Produto String Double deriving (Show, Eq)

--instance Descritivel Produto where
  --descricao (Produto nome preco) =
    --nome ++ " - R$ " ++ show preco

module Pilha (Pilha, vazia, empilhar, topo, desempilhar) where

data Pilha a = Pilha a
vazia = Pilha []

empilhar :: a -> Pilha a -> Pilha a
empilhar x (Pilha xs) = Pilha (x : xs)

topo :: Pilha a -> Maybe a


desempilhar :: Pilha a -> Pilha a
