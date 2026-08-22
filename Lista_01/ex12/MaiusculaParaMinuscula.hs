maiusculaParaMinuscula :: Char -> Char
maiusculaParaMinuscula letra = if letra >= 'A' && letra <= 'Z' then toEnum (fromEnum letra + 32) -- A diferença entre uma letra maiúscula e sua correspondência minúscula é 32 
                               else letra


-- Tabela ASCII
-- 'A' → 65
-- 'B' → 66
-- 'C' → 67
-- ...
-- 'a' → 97
-- 'b' → 98
-- 'c' → 99
