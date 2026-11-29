maior(X, Y, X) :- X >= Y, !.
maior(_, Y, Y).

% O operador ! (Cut) impede que o Prolog tente a segunda cláusula depois de encontrar uma solução válida na primeira.

