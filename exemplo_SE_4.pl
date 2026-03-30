% Diagnóstico de Falha em motor 

% Permite adicionar fatos à base de conhecimento durante a execução
:- dynamic(conhece/2).

diag:-not(menu).
menu:-not(eVela),
    not(eBateriaOuCabo),
    not(eMotorDePartida),
    write("Nao foi possivel diagnosticar o problema"),
    fim.

% Casos de Diagnóstico
eVela :- 
    motorRecebeCombustivel, 
    pergunta("Motor tenta pegar?"), 
    write("O problema eh na vela!"), fim.

eBateriaOuCabo :- 
    not(pergunta("Motor tenta pegar?")), 
    not(pergunta("As luzes acendem?")), 
    write("O problema eh bateria ou cabo!"), fim.

eMotorDePartida :- 
    not(pergunta("Motor tenta pegar?")), 
    pergunta("As luzes acendem?"), 
    write("O problema eh no motor de partida!"), fim.

% Regra Intermediária (Caso 4)
motorRecebeCombustivel :- 
    pergunta("Ha combustivel no tanque?"), 
    pergunta("Ha combustivel no carburador?").

% Lógica de Interação Inteligente (Memória)
pergunta(X) :- conhece(X, sim). % Já sabemos que é sim
pergunta(X) :- conhece(X, _), !, fail. % Já sabemos que é não (falha)
pergunta(X) :- 
    write(X), read(R), 
    assertz(conhece(X, R)), % Salva a resposta na memória
    R == sim.

fim :- retractall(conhece(_, _)). % Limpa a memória ao terminar