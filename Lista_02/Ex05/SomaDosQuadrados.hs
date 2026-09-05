somaDosQuadrados :: Int -> Int
somaDosQuadrados 0 = 0
somaDosQuadrados n = (n ^ 2) + somaDosQuadrados(n - 1)
