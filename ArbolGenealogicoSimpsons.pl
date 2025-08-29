hombre(abraham).
hombre(clancy).
hombre(herbert).
hombre(homero).
hombre(bart).

mujer(mona).
mujer(jacqueline).
mujer(marge).
mujer(patty).
mujer(selma).
mujer(lisa).
mujer(maggie).
mujer(ling).

pareja_de(abraham, mona).
pareja_de(clancy, jacqueline).
pareja_de(homero, marge).
pareja_de(desconocido, selma).

padre_de(abraham, herbert).
padre_de(abraham, homero).
padre_de(clancy, patty).
padre_de(clancy, selma).
padre_de(clancy, marge).
padre_de(homero, bart).
padre_de(homero, lisa).
padre_de(homero, maggie).
padre_de(desconocido, ling).

madre_de(X,Y):-mujer(X), pareja_de(Z,X), padre_de(Z,Y).

hermano_de(X,Y) :-hombre(X), (padre_de(P,X), padre_de(P,Y) ; madre_de(M,X), madre_de(M,Y)), X \= Y.
hermana_de(X,Y) :-mujer(X), (padre_de(P,X), padre_de(P,Y); madre_de(M,X), madre_de(M,Y)), X \= Y.

abuelo_de(X,Z) :-hombre(X), padre_de(X,Y), (padre_de(Y,Z) ; madre_de(Y,Z)).
abuela_de(X,Z) :-mujer(X), madre_de(X,Y), (padre_de(Y,Z) ; madre_de(Y,Z)).

hijo_de(X,Y):-hombre(X), (padre_de(Y,X) ; madre_de(Y,X)).
hija_de(X,Y):-mujer(X), (padre_de(Y,X) ; madre_de(Y,X)).

nieto_de(X,Y) :-hombre(X), (padre_de(Y,Z) ; madre_de(Y,Z)), (padre_de(Z,X) ; madre_de(Z,X)).
nieta_de(X,Y) :-mujer(X), (padre_de(Y,Z) ; madre_de(Y,Z)), (padre_de(Z,X) ; madre_de(Z,X)).

tio_de(X,Y) :-hombre(X), (padre_de(Z,Y) ; madre_de(Z,Y)), hermano_de(X,Z).                  
tia_de(X,Y) :-mujer(X), (padre_de(Z,Y) ; madre_de(Z,Y)), hermana_de(X,Z).     

sobrino_de(X,Y) :-hombre(X), (padre_de(Z,X) ; madre_de(Z,X)), (hermano_de(Z,Y) ; hermana_de(Z,Y)).
sobrina_de(X,Y) :-mujer(X), (padre_de(Z,X) ; madre_de(Z,X)), (hermana_de(Z,Y); hermano_de(Z,Y)).

primo_de(X,Y) :-hombre(X), (padre_de(P1,X) ; madre_de(P1,X)), (padre_de(P2,Y) ; madre_de(P2,Y)), 
    (hermano_de(P1,P2) ; hermana_de(P1,P2)), X \= Y.                                 

prima_de(X,Y) :-mujer(X), (padre_de(P1,X) ; madre_de(P1,X)), (padre_de(P2,Y) ; madre_de(P2,Y)), 
    (hermano_de(P1,P2) ; hermana_de(P1,P2)), X \= Y.   
    











