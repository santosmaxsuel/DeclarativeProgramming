rgbValido :: (Int, Int, Int) -> Bool
rgbValido (r, g, b) =
  r >= 0 && r <= 255 &&
  g >= 0 && g <= 255 &&
  b >= 0 && b <= 255
