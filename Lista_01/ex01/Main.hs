module Main where

import Triangulo

resultado :: Bool -> String
resultado True = "PASSOU"
resultado False = "FALHOU"

test1 :: String
test1 = "area_triangulo 10 4 == 20 ==> " ++
        resultado (area_triangulo 10 4 == 20)

test2 :: String
test2 = "area_triangulo 2 4 == 4 ==> " ++
        resultado (area_triangulo 2 4 == 4)

testTriangulo :: String
testTriangulo = test1 ++ "\n"  ++ test2 ++ "\n"

main :: IO ()
main = putStrLn testTriangulo
