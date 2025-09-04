conexion(vancouver, edmonton, 16).
conexion(vancouver, calgary, 13).
conexion(saskatoon, winnipeg, 20).
conexion(saskatoon, calgary, 9).
conexion(edmonton, saskatoon, 12).
conexion(calgary, edmonton, 4).
conexion(calgary, regina, 14).
conexion(regina, winnipeg, 4).
conexion(regina, saskatoon, 7).

existe_conexion(X,Y):- conexion(X, Y, _).

tiene_aristas(X):- conexion(X, _, _).

cuales_aristas_tiene(X,Y):- conexion(X, Y, _).

%Calculo costo una ciudad intermedia
costo(X, Z, C):- conexion(X, Y, A), conexion(Y, Z, B), C is A+B.

%caso base
costo_r(X,Y,C):- conexion(X,Y,C).

%caso recursivo
costo_r(X,Y,C):- conexion(X, Z, A), costo_r(Z, Y, B), C is A+B.

% Existe un camino si hay un costo 
existe_camino(X,Y) :- costo_r(X,Y,_).




