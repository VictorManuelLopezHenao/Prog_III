nacion(eeuu).
nacion(corea_sur).

es_de_eeuu(west).
enemigo(corea_sur, eeuu).
es_rival(P) :- enemigo(P, eeuu).
proyectil(patriot).
tiene(corea_sur, patriot).
armamento(X) :- proyectil(X).
comercia(west, A, corea_sur):-proyectil(A),tiene(corea_sur, A).

criminal(X):-es_de_eeuu(X), comercia(X, Arma, Pais), armamento(Arma),es_rival(Pais).