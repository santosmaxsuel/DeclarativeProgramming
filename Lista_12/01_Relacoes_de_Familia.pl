pai(joao, pedro).
pai(joao, maria).
pai(carlos, joao).

mae(ana, pedro).
mae(ana, maria).
mae(lucia, joao).

progenitor(X, Y) :- pai(X, Y).
progenitor(X, Y) :- mae(X, Y).

irmao(X, Y) :- pai(P, X), pai(P, Y), !.
irmao(X, Y) :- mae(M, X), mae(M, Y), !.

% Filhos de Joao: Pedro e Maria
% Progenitores de Pedro: Joao e Ana
% Irmaos de Pedro: Maria

avo_homem(X, Y)  :- pai(X, Z), progenitor(Z, Y), !.
avo_mulher(X, Y) :- mae(X, Z), progenitor(Z, Y), !.
