% ==========================================================
% BASE DE DADOS: ALUNOS, DISCIPLINAS E NOTAS
% ==========================================================

% aluno(Nome, Idade, Curso).

aluno(joao, 20, computacao).
aluno(maria, 22, computacao).
aluno(carlos, 19, sistemas).
aluno(ana, 21, computacao).
aluno(pedro, 24, sistemas).
aluno(juliana, 23, engenharia).
aluno(ricardo, 20, engenharia).
aluno(fernanda, 25, computacao).

% nota(Aluno, Disciplina, Nota1, Nota2).

nota(joao, prolog, 8.0, 7.0).
nota(joao, algoritmos, 6.0, 8.0).
nota(joao, banco, 9.0, 7.0).
nota(maria, prolog, 9.0, 8.0).
nota(maria, algoritmos, 8.0, 9.0).
nota(maria, banco, 7.0, 8.0).
nota(carlos, prolog, 5.0, 6.0).
nota(carlos, algoritmos, 7.0, 6.0).
nota(carlos, banco, 6.0, 5.0).
nota(ana, prolog, 10.0, 9.0).
nota(ana, algoritmos, 9.0, 10.0).
nota(ana, banco, 8.0, 9.0).
nota(pedro, prolog, 4.0, 5.0).
nota(pedro, algoritmos, 6.0, 5.0).
nota(pedro, banco, 5.0, 6.0).
nota(juliana, prolog, 7.0, 8.0).
nota(juliana, algoritmos, 8.0, 7.0).
nota(juliana, banco, 9.0, 8.0).
nota(ricardo, prolog, 6.0, 7.0).
nota(ricardo, algoritmos, 5.0, 7.0).
nota(ricardo, banco, 8.0, 6.0).
nota(fernanda, prolog, 9.0, 10.0).
nota(fernanda, algoritmos, 10.0, 9.0).
nota(fernanda, banco, 9.0, 9.0).

% ==========================================================
% QUESTÕES
% ==========================================================

% Faça uma consulta que obtenha as duas notas de João em Prolog e calcule sua média.
% nota(joao, prolog, N1, N2), Media is (N1 + N2) / 2, !.

% media(Aluno, Disciplina, Media).
media(Aluno, Disciplina, Media) :- nota(Aluno, Disciplina, N1, N2), Media is (N1 + N2) / 2, !.

% Calcule a média de Carlos em Prolog.
% nota(carlos, prolog, N1, N2), Media is (N1 + N2) / 2.

% Calcule a média de Ana em Prolog.
% nota(ana, prolog, N1, N2), Media is (N1 + N2) / 2.

% Calcule a média de Pedro em Prolog.
% nota(pedro, prolog, N1, N2), Media is (N1 + N2) / 2.

% Descubra quais alunos possuem a primeira nota de Prolog maior que 8.
% nota(Aluno, prolog, N1, _), N1 > 8.

% Descubra quais alunos possuem a primeira nota de Prolog menor que 6.
% nota(Aluno, prolog, N1, _), N1 < 6.

% Descubra quais alunos obtiveram primeira nota de Prolog maior ou igual a 8.
% nota(Aluno, prolog, N1, _), N1 >= 8.

% Descubra quais alunos obtiveram segunda nota de Prolog menor ou igual a 6.
% nota(Aluno, prolog, _, N2), N2 =< 6.

% Considere que um aluno é aprovado quando: média >= 7. Encontre os alunos que ficaram abaixo da média.
% nota(Aluno, prolog, N1, N2), Media is (N1 + N2) / 2, Media < 7.

% Encontre alunos com idade maior que 21.
% aluno(Nome, Idade, _), Idade > 21.

% Encontre alunos com idade menor que 21.
% aluno(Nome, Idade, _), Idade < 21.

% Encontre alunos com idade maior ou igual a 23.
% aluno(Nome, Idade, _), Idade >= 23.

% Encontre alunos com idade entre 20 e 23, inclusive.
% aluno(Nome, Idade, _), Idade < 21.

% Para cada aluno, calcule qual será sua idade daqui a 5 anos.
% aluno(Nome, Idade, _), IdadeFutura is Idade + 5.

% Calcule qual era a idade de cada aluno há 3 anos.
% aluno(Nome, Idade, _), IdadePassada is Idade - 3.

% Calcule a idade de cada aluno daqui a 10 anos e mostre somente aqueles que terão pelo menos 30 anos.
% aluno(Nome, Idade, _), IdadeFutura is Idade + 10, IdadeFutura >= 30.

% Quais alunos de Computação possuem idade maior que 21?
% aluno(Nome, Idade, computacao), Idade > 21.

% Quais alunos de Sistemas possuem média de Prolog maior que 5?
% aluno(Nome, Idade, sistemas), nota(Nome, prolog, N1, N2), Media is (N1 + N2) / 2, Media > 5.

% Quais alunos de Engenharia possuem primeira nota maior ou igual a 7?
% aluno(Nome, _, engenharia), nota(Nome, _, N1, _), N1 >= 7.

% Crie um predicado: aprovado(Aluno, Disciplina) que seja verdadeiro quando a média das duas notas do aluno for maior ou igual a 7.
aprovado(Aluno, Disciplina) :- nota(Aluno, Disciplina, N1, N2), Media is (N1 + N2) / 2, Media >= 7.
