data Mes
    = Janeiro | Fevereiro | Marco | Abril | Maio | Junho | Julho | Agosto | Setembro | Outubro | Novembro | Dezembro
    deriving (Show, Eq)

numeroMes :: Mes -> Int
numeroMes Janeiro   = 1
numeroMes Fevereiro = 2
numeroMes Marco     = 3
numeroMes Abril     = 4
numeroMes Maio      = 5
numeroMes Junho     = 6
numeroMes Julho     = 7
numeroMes Agosto    = 8
numeroMes Setembro  = 9
numeroMes Outubro   = 10
numeroMes Novembro  = 11
numeroMes Dezembro  = 12

diasDoMes :: Mes -> Int
diasDoMes Janeiro   = 31
diasDoMes Fevereiro = 28
diasDoMes Marco     = 31
diasDoMes Abril     = 30
diasDoMes Maio      = 31
diasDoMes Junho     = 30
diasDoMes Julho     = 31
diasDoMes Agosto    = 31
diasDoMes Setembro  = 30
diasDoMes Outubro   = 31
diasDoMes Novembro  = 30
diasDoMes Dezembro  = 31

ehMesDeFerias :: Mes -> Bool
ehMesDeFerias Janeiro  = True
ehMesDeFerias Julho    = True
ehMesDeFerias Dezembro = True
ehMesDeFerias _        = False

main :: IO ()
main = do
    print ( numeroMes Marco )          -- 3
    print ( diasDoMes Fevereiro )      -- 28
    print ( diasDoMes Novembro )       -- 30
    print ( ehMesDeFerias Julho )      -- True
    print ( ehMesDeFerias Abril )      -- False
