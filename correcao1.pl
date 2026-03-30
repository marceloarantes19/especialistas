% Menu Principal
menu :-
    writeln('-----------------------------------------'),
    writeln('ESCOLHA O EXERCICIO:'),
    writeln('1. Media de 4 notas'),
    writeln('2. Quadrado (Area, Perimetro, Diagonal)'),
    writeln('3. Circulo (Diametro, Perimetro, Area)'),
    writeln('4. Tipo de Triangulo'),
    writeln('5. Raizes da Equacao de 2o. Grau'),
    writeln('0. Sair'),
    writeln('-----------------------------------------'),
    write('Opcao: '), read(Opcao),
    processar(Opcao).

processar(0) :- writeln('Saindo...'), !.
processar(1) :- media, menu.
processar(2) :- quadrado, menu.
processar(3) :- circulo, menu.
processar(4) :- triangulo, menu.
processar(5) :- equacao, menu.
processar(_) :- writeln('Opcao invalida!'), menu.

% Exercício 2: Média de quatro notas
media :-
    writeln('--- Media de 4 Notas ---'),
    write('Nota 1: '), read(N1),
    write('Nota 2: '), read(N2),
    write('Nota 3: '), read(N3),
    write('Nota 4: '), read(N4),
    Media is (N1 + N2 + N3 + N4) / 4,
    format('Media Final: ~2f~n', [Media]).

% Exercício 3: Quadrado
quadrado :-
    writeln('--- Propriedades do Quadrado ---'),
    write('Lado: '), read(L),
    Area is L * L,
    Perimetro is 4 * L,
    Diagonal is L * sqrt(2),
    format('Area: ~2f~n', [Area]),
    format('Perimetro: ~2f~n', [Perimetro]),
    format('Diagonal: ~2f~n', [Diagonal]).

% Exercício 4: Círculo
circulo :-
    writeln('--- Propriedades do Circulo ---'),
    write('Raio: '), read(R),
    Diametro is 2 * R,
    Perimetro is 2 * pi * R,
    Area is pi * R * R,
    format('Diametro: ~2f~n', [Diametro]),
    format('Perimetro: ~2f~n', [Perimetro]),
    format('Area: ~2f~n', [Area]).

% Exercício 5: Tipo de Triângulo
triangulo :-
    writeln('--- Tipo de Triangulo ---'),
    write('Lado A: '), read(A),
    write('Lado B: '), read(B),
    write('Lado C: '), read(C),
    verificar_triangulo(A, B, C).

verificar_triangulo(A, B, C) :-
    A + B > C, A + C > B, B + C > A,
    !,
    determinar_tipo(A, B, C).

verificar_triangulo(_, _, _) :-
    writeln('Os valores nao formam um triangulo.').

determinar_tipo(A, A, A):-writeln('Triangulo Equilatero').
determinar_tipo(A, A, _):-writeln('Triangulo Isosceles').
determinar_tipo(A, _, A):-writeln('Triangulo Isosceles').
determinar_tipo(_, A, A):-writeln('Triangulo Isosceles').
determinar_tipo(_, _, _):-writeln('Triangulo Escaleno').

% Exercício 6: Raízes da Equação do segundo grau
equacao :-
    writeln('--- Raizes Equacao 2o. Grau ---'),
    write('Coeficiente a: '), read(A),
    write('Coeficiente b: '), read(B),
    write('Coeficiente c: '), read(C),
    validar_equacao(A, B, C).

validar_equacao(0, _, _):-writeln('Nao e uma equacao do 2o. grau (a=0).').
validar_equacao(A, B, C):- 
    Delta is (B * B) - (4 * A * C), 
    calcular_raizes(A, B, Delta).

calcular_raizes(_, _, Delta):-Delta < 0, writeln('Nao existem raizes reais.').
calcular_raizes(A, B, 0):-X is -B / (2 * A), format('Raiz unica: ~2f~n', [X]).
calcular_raizes(A, B, Delta):-
    X1 is (-B + sqrt(Delta)) / (2 * A),
    X2 is (-B - sqrt(Delta)) / (2 * A),
    format('Raiz 1: ~2f~n', [X1]),
    format('Raiz 2: ~2f~n', [X2]).
