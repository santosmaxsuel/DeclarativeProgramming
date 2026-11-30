gravar_dados :-
    write('Nome: '), read(Nome),
    write('Idade'), read(Idade),

    open('pessoas.txt', append, S),

    write(S, Nome),
    write(S, ' '),
    write(S, Idade),
    nl(S),
    close(S).
    
ler_arquivo(Arquivo) :-
    open(Arquivo, read, S),
    mostrar_linhas(S),
    close(S).

mostrar_linhas(S) :-
    read_line_to_string(S, Linha),
    (Linha == end_of_file ->
          true;

          writeln(Linha),
          mostrar_linhas(S)
    ).

copiar_arquivo(Origem, Destino) :-
    open(Origem, read, S1),
    open(Destino, write, S2),
    copy_stream_data(S1, S2),
    close(S1),
    close(S2).
