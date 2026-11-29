% Exercicios 1 a 5

pai(carlos, joao). pai(carlos, paula).
mae(lucia, joao). mae(lucia, paula).

pai(joao, pedro). pai(joao, maria).
mae(ana, pedro). mae(ana, maria).

pai(roberto, bruno). pai(roberto, bia).
mae(paula, bruno). mae(paula, bia).

pai(pedro, daniel). pai(pedro, clara).
mae(sofia, daniel). mae(sofia, clara).

pai(tiago, luiza). mae(maria, luiza).

progenitor(X, Y) :- pai(X, Y).
progenitor(X, Y) :- mae(X, Y).

irmao(X, Y) :- pai(P, X), pai(P, Y), mae(M, X), mae(M, Y), dif(X, Y).

% Filhos de Joao: Pedro e Maria
% Progenitores de Pedro: Joao e Ana
% Irmaos de Pedro: Maria

avo_homem(X, Y)  :- pai(X, Z), progenitor(Z, Y), !.
avo_mulher(X, Y) :- mae(X, Z), progenitor(Z, Y), !.

tio(X, Y) :- irmao(X, Z), progenitor(Z, Y).
tia(X, Y) :- irmao(X, Z), progenitor(Z, Y).

descendente(X, Y) :- progenitor(Y, X).
descendente(X, Y) :- progenitor(Z, X), descendente(Z, Y).

primo(X, Y) :- progenitor(PX, X), progenitor(PY, Y), irmao(PX, PY), dif(X, Y).

parente(X, Y) :-
  dif(X, Y),
  (
    descendente(X, Y);
    descendente(Y, X);
    irmao(X, Y);
    primo(X, Y);
    tio(X, Y);
    tio(Y, X);
    tia(X, Y);
    tia(Y, X)
  ).
