% Menu Principal
menu :-
    writeln('-----------------------------------------'),
    writeln('ESCOLHA O EXERCICIO (Recursividade e Listas):'),
    writeln('1. Calcular X elevado a Y (Recursivo)'),
    writeln('2. Calcular n-ezimo numero Fibonacci'),
    writeln('3. Mostrar Binario de um numero'),
    writeln('4. Quantidade de elementos em uma lista'),
    writeln('5. Soma de elementos em uma lista'),
    writeln('6. Maior elemento em uma lista'),
    writeln('7. Estrutura de dados Pilha'),
    writeln('8. Estrutura de dados Fila'),
    writeln('0. Sair'),
    writeln('-----------------------------------------'),
    write('Opcao: '), read(Opcao),
    processar(Opcao).

processar(0) :- writeln('Saindo...'), !.
processar(1) :- exercicio1, menu.
processar(2) :- exercicio2, menu.
processar(3) :- exercicio3, menu.
processar(4) :- exercicio4, menu.
processar(5) :- exercicio5, menu.
processar(6) :- exercicio6, menu.
processar(7) :- exercicio7, menu.
processar(8) :- exercicio8, menu.
processar(_) :- writeln('Opcao invalida!'), menu.

% 1. Calcular X elevado a Y - Recursivo
exercicio1 :-
    writeln('--- Calcular X^Y ---'),
    write('Base (X): '), read(X),
    write('Expoente (Y): '), read(Y),
    potencia(X, Y, R),
    format('Resultado: ~w^~w = ~w~n', [X, Y, R]).

potencia(_, 0, 1) :- !.
potencia(X, Y, R) :- 
    Y > 0, 
    NY is Y - 1, 
    potencia(X, NY, NR), 
    R is X * NR.

% 2. Calcular n-ezimo número Fibonacci
exercicio2 :-
    writeln('--- Fibonacci ---'),
    write('Posicao (n): '), read(N),
    fibonacci(N, R),
    format('O ~wo. termo de Fibonacci e: ~w~n', [N, R]).

fibonacci(0, 0) :- !.
fibonacci(1, 1) :- !.
fibonacci(N, R) :-
    N > 1,
    N1 is N - 1,
    N2 is N - 2,
    fibonacci(N1, R1),
    fibonacci(N2, R2),
    R is R1 + R2.

% 3. Mostrar Binario que representa um numero natural
exercicio3 :-
    writeln('--- Conversor Binario ---'),
    write('Numero: '), read(N),
    write('Binario: '),
    mostrar_binario(N),
    nl.

mostrar_binario(0) :- write(0), !.
mostrar_binario(1) :- write(1), !.
mostrar_binario(N) :-
    N > 1,
    Resto is N mod 2,
    Quociente is N // 2,
    mostrar_binario(Quociente),
    write(Resto).

% 4. Quantidade de elementos em uma lista
exercicio4 :-
    writeln('--- Quantidade na Lista ---'),
    write('Lista (ex [1,2,3]): '), read(L),
    quantidade(L, Q),
    format('A lista possui ~w elementos.~n', [Q]).

quantidade([], 0) :- !.
quantidade([_|T], Q) :- 
    quantidade(T, NQ), 
    Q is NQ + 1.

% 5. Retornar a soma de elementos de uma lista
exercicio5 :-
    writeln('--- Soma da Lista ---'),
    write('Lista (ex [1,2,3]): '), read(L),
    soma(L, S),
    format('A soma e: ~w~n', [S]).

soma([], 0) :- !.
soma([H|T], S) :- 
    soma(T, NS), 
    S is NS + H.

% 6. Maior elemento de uma lista
exercicio6 :-
    writeln('--- Maior Elemento ---'),
    write('Lista (ex [1,5,2]): '), read(L),
    validar_maior(L).

validar_maior([]) :- writeln('Lista vazia!'), !.
validar_maior(L) :- 
    maior(L, M), 
    format('O maior elemento e: ~w~n', [M]).

maior([X], X) :- !.
maior([H|T], M) :- 
    maior(T, MT), 
    comparar_maior(H, MT, M).

comparar_maior(A, B, A) :- A >= B, !.
comparar_maior(_, B, B).

% 7. Estrutura de dados Pilha (empilhar, desempilhar, pilhaVazia)
exercicio7 :-
    writeln('--- Pilha (Exemplo de Fluxo) ---'),
    pilhaVazia(P0),
    writeln('Empilhando 10, 20...'),
    empilhar(10, P0, P1),
    empilhar(20, P1, P2),
    format('Pilha atual: ~w~n', [P2]),
    writeln('Desempilhando...'),
    desempilhar(P2, E, P3),
    format('Elemento removido: ~w~n', [E]),
    format('Pilha final: ~w~n', [P3]).

pilhaVazia([]) :- !.
empilhar(E, P, [E|P]).
desempilhar([E|P], E, P).

% 8. Estrutura de dados Fila (enfileira, desenfileira, filaVazia)
exercicio8 :-
    writeln('--- Fila (Exemplo de Fluxo) ---'),
    filaVazia(F0),
    writeln('Enfileirando 1, 2...'),
    enfileira(1, F0, F1),
    enfileira(2, F1, F2),
    format('Fila atual: ~w~n', [F2]),
    writeln('Desenfileirando...'),
    desenfileira(F2, E, F3),
    format('Elemento removido: ~w~n', [E]),
    format('Fila final: ~w~n', [F3]).

filaVazia([]) :- !.
enfileira(E, [], [E]) :- !.
enfileira(E, [H|T], [H|NT]) :- enfileira(E, T, NT).
desenfileira([E|F], E, F).
