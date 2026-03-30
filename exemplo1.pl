animal(zebra).
animal(leao).
animal(elefante).
vegetal(folha).
vegetal(capim).
come(zebra, capim).
come(elefante, folha).
come(leao, zebra).

herbivoro(X):-animal(X), come(X, Y), vegetal(Y).

carnivoro(X):-animal(X), come(X, Y), animal(Y).