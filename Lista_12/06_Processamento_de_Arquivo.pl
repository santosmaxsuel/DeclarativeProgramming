gravar_dados :-
    write('Nome: '), read(Nome),
    write('Idade'), read(Idade),

    open('pessoas.txt', append, S),

    write(S, Nome),
    write(S, ' '),
    write(S, Idade),
    nl(S),
    close(S).
    
