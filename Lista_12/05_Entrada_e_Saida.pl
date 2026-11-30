ler_dados :-
  write('Nome: '), read(Nome),
  write('Idade: '), read(Idade),
  write('Cidade: '), read(Cidade),
  write(Nome), nl,
  write(Idade), nl,
  write(Cidade), nl.

cadastrar_pessoa :-
  write('Nome: '), read(Nome),
  write('Idade: '), read(Idade),
  write('Profissao: '), read(Profissao),

  assertz(pessoa_cadastrada(Nome,Idade,Profissao)),

  write('Cadastrado: '),
  write(Nome), nl.

menu :-
    repeat,
    writeln('1 - Cadastrar pessoa'),
    writeln('2 - Consultar pessoa'),
    writeln('3 - Listar pessoas'),
    writeln('4 - Sair'),
    read(Opcao),

    (Opcao = 1 -> cadastrar_pessoa;
     Opcao = 2 -> consultar_pessoa;
     Opcao = 3 -> listar_pessoas;
     Opcao = 4 -> writeln('Saindo...');
     writeln('Opcao invalida')),

    Opcao = 4, !.
