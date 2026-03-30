% Falhas em Computador
diag:-not(menu).

menu:-not(diagnostico(fonte_queimada)),
    not(diagnostico(problema_memoria)),
    writeln('Nao foi possivel diagnosticar o problema').

diagnostico(fonte_queimada) :- 
    verifica('O computador nao liga?'), 
    verifica('Ventoinha sem barulho?'),
    writeln('O problema e fonte queimada').

diagnostico(problema_memoria) :- 
    verifica('O computador liga?'), 
    verifica('Ocorre a tela azul da morte?'),
    writeln('O problema e memoria').

% Lógica de interação com o usuário
verifica(Pergunta) :-
    format('~w (s/n): ', [Pergunta]),
    read(Resposta),
    Resposta == s.

