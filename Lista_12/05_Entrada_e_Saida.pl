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
