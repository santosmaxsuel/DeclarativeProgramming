dados = [1..10]

resultado = filter (\x -> x > 20) (map (\x -> x ^ 2) (filter (\x -> even x) dados))

composicao = filter (>10) . map (^2) . filter even $ dados
