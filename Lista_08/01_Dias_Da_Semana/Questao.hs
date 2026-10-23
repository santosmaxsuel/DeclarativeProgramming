data DiaSemana = Segunda | Terca | Quarta | Quinta | Sexta | Sabado | Domingo deriving (Show, Eq)

ehDiaUtil :: DiaSemana -> Bool
ehDiaUtil Segunda = True
ehDiaUtil Terca   = True
ehDiaUtil Quarta  = True
ehDiaUtil Quinta  = True
ehDiaUtil Sexta   = True
ehDiaUtil _       = False

ehFimDeSemana :: DiaSemana -> Bool
ehFimDeSemana Sabado  = True
ehFimDeSemana Domingo = True
ehFimDeSemana _       = False

proximoDia :: DiaSemana -> DiaSemana
proximoDia Segunda = Terca
proximoDia Terca   = Quarta
proximoDia Quarta  = Quinta
proximoDia Quinta  = Sexta
proximoDia Sexta   = Sabado
proximoDia Sabado  = Domingo
proximoDia Domingo = Segunda

main :: IO()
main = do
  print ( ehDiaUtil Segunda )
  print ( ehDiaUtil Domingo )
  print ( ehFimDeSemana Sabado )
  print ( proximoDia Sexta )
