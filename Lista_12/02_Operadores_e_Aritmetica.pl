soma(X, Y, R) :- R is X+Y.
subtracao(X, Y, R) :- R is X-Y.
multiplicacao(X, Y, R) :- R is X*Y.
divisao(X, Y, R) :- Y =\= 0, R is X/Y.

media(A, B, C, M) :- M is (A+B+C) / 3.

maior3(A, B, C, A) :- A >= B, A >= C, !.
maior3(_, B, C, B) :- B >= C, !.
maior3(_, _, C, C).
