trans(q0, 0, q1).
trans(q0, 1, q0).

trans(q1, 0, q0).
trans(q1, 1, q1).

final(q0).

aceita(Estado, []) :- final(Estado).
aceita(Estado, [Simbolo|Resto]) :-
      trans(Estado, Simbolo, Proximo),
      aceita(Proximo, Resto).

% -------------------------------------------------

trans(q0, 0, q1).
trans(q0, 1, q0).

trans(q1, 0, q1).
trans(q1, 1, q2).

trans(q2, 0, q1).
trans(q2, 1, q0).

final(q2).

aceita(Estado, []) :- final(Estado), !.
aceita(Estado, [S|R]) :- trans(Estado, S, P), aceita(P, R).
