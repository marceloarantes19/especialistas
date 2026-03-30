% EXEMPLO 1 - DIAGNOSTICO DE ANIMAIS
% FATOS: Características básicas
tem_pelo(rex).
late(rex).

tem_penas(piu_piu).
voa(piu_piu).

% REGRAS: Como o especialista deduz a classe do animal
eh_cachorro(X) :- 
    tem_pelo(X), 
    late(X).

eh_passaro(X) :- 
    tem_penas(X), 
    voa(X).

    