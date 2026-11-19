% ===============================================================
% EXERCICIO 1 - REGIOES DAS 27 UNIDADES FEDERATIVAS
% ===============================================================

% regiao(UnidadeFederativa, Regiao).

% ----------------
% Regiao norte
% ----------------
regiao(acre, norte).
regiao(amapa, norte).
regiao(amazonas, norte).
regiao(para, norte).
regiao(rondonia, norte).
regiao(roraima, norte).
regiao(tocantins, norte).

% ----------------
% Regiao Nordeste
% ----------------
regiao(alagoas, nordeste).
regiao(bahia, nordeste).
regiao(ceara, nordeste).
regiao(maranhao, nordeste).
regiao(paraiba, nordeste).
regiao(pernambuco, nordeste).
regiao(piaui, nordeste).
regiao(rio_grande_do_norte, nordeste).
regiao(sergipe, nordeste).


% ----------------
% Regiao Centro-Oeste
% ----------------
regiao(distrito_federal, centro_oeste).
regiao(goias, centro_oeste).
regiao(mato_grosso, centro_oeste).
regiao(mato_grosso_do_sul, centro_oeste).

% ----------------
% Regiao Sudeste
% ----------------
regiao(espirito_santo, sudeste).
regiao(minas_gerais, sudeste).
regiao(rio_de_janeiro, sudeste).
regiao(sao_paulo, sudeste).

% ----------------
% Regiao Sul
% ----------------
regiao(parana, sul).
regiao(rio_grande_do_sul, sul).
regiao(santa_catarina, sul).

% ===============================================================
% EXERCICIO 2 - CAPITAIS DE TODAS AS UNIDADES FEDERATIVAS
% ===============================================================

% capital_estadual(UnidadeFederativa, Capital).

% Norte
capital_esadual(acre, rio_branco).
capital_estadual(amapa, macapa).
capital_estadual(amazonas, manaus).
capital_estadual(para, belem).
capital_estadual(rondonia, porto_velho).
capital_estadual(roraima, boa_vista).
capital_estadual(tocantins, palmas).

% Nordeste
capital_estadual(alagoas, maceio).
capital_estadual(bahia, salvador).
capital_estadual(ceara, fortaleza).
capital_estadual(maranhao, sao_luis).
capital_estadual(paraiba, joao_pessoa).
capital_estadual(pernambuco, recife).
capital_estadual(piaui, teresina).
capital_estadual(rio_grande_do_norte, natal).
capital_estadual(sergipe, aracaju).

% Centro-Oeste
capital_estadual(distrito_federal, brasilia).
capital_estadual(goias, goiania).
capital_estadual(mato_grosso, cuiaba).
capital_estadual(mato_grosso_do_sul, campo_grande).

% Sudeste
capital_estadual(espirito_santo, vitoria).
capital_estadual(minas_gerais, belo_horizonte).
capital_estadual(rio_de_janeiro, rio_de_janeiro).
capital_estadual(sao_paulo, sao_paulo).

% Sul
capital_estadual(parana, curitiba).
capital_estadual(rio_grande_do_sul, porto_alegre).
capital_estadual(santa_catarina, florianopolis).

capital_federal(brasilia).

% ===============================================================
% EXERCICIO 3 - MUNICIPIOS CADASTRADOS
% ===============================================================

% municipio(Municipio, UnidadeFederativa).

% Bahia
municipio(salvador, bahia).
municipio(vitoria_da_conquista, bahia).
municipio(jequie, bahia).
municipio(ilheus, bahia).
municipio(itabuna, bahia).
municipio(barreiras, bahia).
municipio(porto_seguro, bahia).

% Sao Paulo
municipio(sao_paulo, sao_paulo).
municipio(campinas, sao_paulo).
municipio(santos, sao_paulo).
municipio(ribeirao_preto, sao_paulo).

% Minas Gerais
municipio(belo_horizonte, minas_gerais).
municipio(uberlandia, minas_gerais).
municipio(juiz_de_fora, minas_gerais).
municipio(montes_claros, minas_gerais).

% Pernambuco
municipio(recife, pernambuco).
municipio(caruaru, pernambuco).
municipio(petrolina, pernambuco).

% Ceara
municipio(fortaleza, ceara).
municipio(juazeiro_do_norte, ceara).
municipio(sobral, ceara).

% Goias
municipio(goiania, goias).
municipio(anapolis, goias).
municipio(rio_verde, goias).

% Parana
municipio(curitiba, parana).
municipio(londrina, parana).
municipio(maringa, parana).

% Rio Grande do Sul
municipio(porto_alegre, rio_grande_do_sul).
municipio(caxias_do_sul, rio_grande_do_sul).
municipio(pelotas, rio_grande_do_sul).

% Amazonas
municipio(manaus, amazonas).
municipio(parintins, amazonas).

% Para
municipio(belem, para).
municipio(santarem, para).

% Distrito Federal
municipio(brasilia, distrito_federal).

% ===============================================================
% EXERCICIO 4 - CONSULTAS SOBRE FATOS
% ===============================================================

% regiao(bahia, R).
% regiao(minas_gerais, R)
% regiao(parana, R).
% capital_estadual(bahia, C).
% capital_estadual(amazonas, C).
% municipio(salvador, E).
% municipio(ilheus, E).
% municipio(campinas, E).

% ===============================================================
% EXERCICIO 5 - CONSULTAS COM VARIAVEIS
% ===============================================================

% regiao(E, nordeste).
% regiao(E, sudeste).
% capital_estadual(_, C).
% municipio(C, bahia).
% municipio(C, minas_gerais).
% setof(E, M^municipio(M, E), Estados). ou distinct(E, municipio(_, E)).

% ===============================================================
% EXERCICIO 6 - MUNICIPIO PERTENCE A UMA REGIAO
% ===============================================================

% cidade_da_regiao(Cidade, Regiao).
cidade_da_regiao(Cidade, Regiao) :- municipio(Cidade, Estado), regiao(Estado, Regiao).

% eh_capital_estadual(Cidade).
eh_capital_estadual(Cidade) :- capital_estadual(_, Cidade).

% cidades_da_regiao(Regiao, Cidade).
cidades_da_regiao(Regiao, Cidade) :- cidade_da_regiao(Cidade, Regiao).

% capitais_da_regiao(Regiao, Capital).
capitais_da_regiao(Regiao, Capital) :- regiao(Estado, Regiao) , capital_estadual(Estado, Capital).

% ===============================================================
% EXERCICIO 7 - REGRAS COMPOSTAS
% ===============================================================

% estado_da_cidade(Cidade, Estado).
estado_da_cidade(Cidade, Estado) :- municipio(Cidade, Estado).

% regiao_da_capital(Capital, Regiao).
regiao_da_capital(Capital, Regiao) :- capital_estadual(Estado, Capital), regiao(Estado, Regiao).

% municipio_e_capital(Cidade, Estado).
municipio_e_capital(Cidade, Estado) :- municipio(Cidade, Estado), capital_estadual(Estado, Cidade).

% ===============================================================
% EXERCICIO 8 - FINDALL/3 - /3 SIGNIFICA 3 ARGUMENTOS
% ===============================================================

% findall(Template, Objetivo, Lista).
% Template -> Define o que será coletado em cada solução;
% Objetivo -> Condição que o Prolog deve executar para encontrar as soluções;
% Lista    -> Variável que receberá todos os resultados encontrados.

% findall(C, municipio(C, bahia), Cidades).
% C                   -> O que coletar;
% municipio(C, bahia) -> Onde procurar;
% Cidades             -> Onde guardar.

% findall(E, regiao(E, nordeste), Estados_Nordeste).

% findall(C, capitais_da_regiao(nordeste, C), Capitais_Nordeste).

% informacoes_cidade(Cidade, Estado, Regiao).
informacoes_cidade(Cidade, Estado, Regiao) :- municipio(Cidade, Estado), regiao(Estado, Regiao).

% lista_capitais(nordeste, Capitais).
lista_capitais(nordeste, Capitais) :- findall(C, regiao(C, nordeste), Capitais).

% lista_cidades_regiao(Regiao, Cidades).
lista_cidades_regiao(Regiao, Cidades) :- findall(C, cidade_da_regiao(C, Regiao), Cidades).

