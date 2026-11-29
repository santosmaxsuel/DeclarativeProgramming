maior(X, Y, X) :- X >= Y, !.
maior(_, Y, Y).

% O operador ! (Cut) impede que o Prolog tente a segunda cláusula depois de encontrar uma solução válida na primeira.

classifica_nota(N) :- between(0, 10, N), N =< 4, !, writeln(insuficiente).
classifica_nota(N) :- between(0, 10, N), N =< 6, !, writeln(regular).
classifica_nota(N) :- between(0, 10, N), N =< 8, !, writeln(bom).
classifica_nota(N) :- between(0, 10, N), !, writeln(excelente).
