soma(X, Y, R) :- R is X+Y.
subtracao(X, Y, R) :- R is X-Y.
multiplicacao(X, Y, R) :- R is X*Y.
divisao(X, Y, R) :- Y =\= 0, R is X/Y.

media(A, B, C, M) :- M is (A+B+C) / 3.

maior3(A, B, C, A) :- A >= B, A >= C, !.
maior3(_, B, C, B) :- B >= C, !.
maior3(_, _, C, C).

bhaskara(A, B, C, X1, X2) :-
  A =\= 0,
  Delta is B*B - 4*A*C,
  raizes(Delta, A, B, X1, X2).

raizes(D, _, _, sem_raizes_reais, sem_raizes_reais) :- D < 0, !.
raizes(0, A, B, X, X) :-
  !,
  X is -B/(2*A).
raizes(D, A, B, X1, X2) :-
  D > 0,
  R is sqrt(D),
  X1 is (-B+R)/(2*A),
  X2 is (-B+R)/(2*A).

classifica(N) :-
  (
    N > 0 -> write(positivo);
    N < 0 -> write(negativo);
    write(zero)
  ), nl,

  (integer(N) ->
    (0 is N mod 2 -> write(par);
    write(impar)), nl;
    true
  ).
