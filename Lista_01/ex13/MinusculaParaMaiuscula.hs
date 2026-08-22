minusculaParaMaiuscula :: Char -> Char
minusculaParaMaiuscula letra = if letra >= 'a' && letra <= 'z' then toEnum (fromEnum letra - 32)
                              else letra 
