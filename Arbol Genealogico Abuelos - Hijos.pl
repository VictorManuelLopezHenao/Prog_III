hombre(humberto).
hombre(victor).
hombre(juan_jose).
hombre(diego).

mujer(dolly).
mujer(janed).
mujer(ana_sofia).

progenitor(humberto, janed).
progenitor(dolly, janed).
progenitor(janed, victor).
progenitor(janed, juan_jose).
progenitor(janed, ana_sofia).
progenitor(diego, juan_jose).
progenitor(diego, ana_sofia).

padre(X,Y):-hombre(X), progenitor(X,Y).
madre(X,Y):-mujer(X), progenitor(X,Y).

hermanos(X,Y):-progenitor(P,X), progenitor(P,Y), X\=Y.

abuelo(X,Z):-hombre(X), progenitor(X,Y), progenitor(Y,Z).
abuela(X,Z):-mujer(X), progenitor(X,Y), progenitor(Y,Z).

nieto(X,Y):-hombre(X), progenitor(Y,Z), progenitor(Z,X).
nieta(X,Y):-mujer(X), progenitor(Y,Z), progenitor(Z,X).





