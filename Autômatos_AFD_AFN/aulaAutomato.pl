% ?- aceita(q0, [1,0,1,0]).

transicao(q0, 0, q1).
transicao(q0, 1, q1).
transicao(q1, 0, q0).
transicao(q1, 1, q0).

final(q0).
aceita(Q, []) :- final(Q), !.
aceita(Q, [H|T]) :- transicao(Q, H, Q2), aceita(Q2, T).
