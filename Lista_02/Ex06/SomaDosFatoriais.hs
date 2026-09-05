fatorial :: Int -> Int
fatorial 0 = 1
fatorial n = n * fatorial(n - 1)

somaDosFatoriais :: Int -> Int
somaDosFatoriais 0 = 1
somaDosFatoriais n = fatorial(n) + somaDosFatoriais(n - 1)
