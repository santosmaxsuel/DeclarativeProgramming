aplicarDuaVezes :: (a -> a) -> a -> a
aplicarDuaVezes f x = f (f x)
