% Fatos (Catalogo de Filmes)
filme('Matrix', ficcao, acao).
filme('Senhor dos Aneis', fantasia, acao).
filme('Interestelar', ficcao, drama).

% Regras de Recomendacao
recomenda(Filme, Genero, Estilo) :-
    filme(Filme, Genero, Estilo).

recomenda_relaxante(Filme) :-
    filme(Filme, _, drama).

% Menu de Interacao Refatorado
menu_filmes :- 
    writeln('--- Sistema de Recomendacao de Filmes ---'),
    write('Qual genero voce prefere? '), read(G),
    write('Qual estilo? '), read(E),
    exibir_recomendacao(G, E).

exibir_recomendacao(G, E) :-
    recomenda(F, G, E), !,
    format('Recomendo: ~w~n', [F]).

exibir_recomendacao(_, _) :- !,
    writeln('Nao temos filmes com essa combinacao.').
