maior(X, Y, X) :- X >= Y, !.
maior(_, Y, Y).

% O operador ! (Cut) impede que o Prolog tente a segunda cláusula depois de encontrar uma solução válida na primeira.

classifica_nota(N) :- between(0, 10, N), N =< 4, !, writeln(insuficiente).
classifica_nota(N) :- between(0, 10, N), N =< 6, !, writeln(regular).
classifica_nota(N) :- between(0, 10, N), N =< 8, !, writeln(bom).
classifica_nota(N) :- between(0, 10, N), !, writeln(excelente).

cor(1, azul).
cor(2, verde).
cor(3, vermelho).

escolhe_cor(X) :- cor(_, X).
escolhe_cor_primeira(X) :- cor(_, X), !.

% O Cut (!) interrompe o backtracking naquele ponto, impedindo que outras cores sejam retornadas

f(X) :- X < 3, !.
f(X) :- X < 6, !.
f(4).

% Em f(4), o Cut da segunda cláusula impede que o Prolog alcance o fato f(4) durante o Backtracking.

classifica_idade(I, crianca) :- integer(I), I >= 0, I =< 12, !.
classifica_idade(I, adolescente) :- integer(I), I >= 13, I =< 17, !.
classifica_idade(I, adulto) :- integer(I), I >= 18, I =< 59, !.
classifica_idade(I, idoso) :- integer(I), I > 60, !.
