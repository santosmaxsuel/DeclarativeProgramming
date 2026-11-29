primeiro([X|_], X).

ultimo([X], X).
ultimo([_|Cauda], X) :- ultimo(Cauda, X).

soma_lista([], 0).
soma_lista([X|Xs], S) :- soma_lista(Xs, R), S is X+R.

maior_lista([X], X).
maior_lista([X|Cauda], M) :- maior_lista(Cauda, MaiorCauda), (X >= MaiorCauda -> M=X; M=MaiorCauda).

remove_elemento(X,[X|Cauda], Cauda) :- !.
remove_elemento(X, [Y|Cauda], [Y|NovaCauda]) :- remove_elemento(X, Cauda, NovaCauda).
