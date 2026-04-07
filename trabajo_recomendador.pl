:- dynamic pref_genero/1.
:- dynamic pref_plataforma/1.
:- dynamic pref_presupuesto/1.
:- dynamic pref_modo/1.
:- dynamic pref_edad/1.
:- dynamic historial/1.

videojuego(fifa23, deportes, playstation, 60, multijugador, 3).
videojuego(call_of_duty, accion, pc, 70, multijugador, 18).
videojuego(minecraft, aventura, pc, 30, multijugador, 7).
videojuego(zelda, aventura, nintendo, 60, individual, 10).
videojuego(resident_evil, terror, pc, 50, individual, 18).
videojuego(fortnite, accion, pc, 0, multijugador, 12).
videojuego(god_of_war, accion, playstation, 60, individual, 18).
videojuego(animal_crossing, simulacion, nintendo, 50, individual, 3).
videojuego(valorant, accion, pc, 0, multijugador, 16).
videojuego(among_us, estrategia, pc, 5, multijugador, 7).
videojuego(league_of_legends, accion, pc, 0, multijugador, 12).
videojuego(dota2, accion, pc, 0, multijugador, 12).
videojuego(cyberpunk2077, rpg, pc, 60, individual, 18).
videojuego(elden_ring, rpg, pc, 60, individual, 18).
videojuego(spiderman, accion, playstation, 60, individual, 12).
videojuego(horizon, aventura, playstation, 60, individual, 12).
videojuego(halo, accion, xbox, 60, multijugador, 16).
videojuego(forza_horizon, carreras, xbox, 60, multijugador, 3).
videojuego(mario_kart, carreras, nintendo, 50, multijugador, 3).
videojuego(smash_bros, pelea, nintendo, 60, multijugador, 10).

oferta(fortnite).
oferta(valorant).
oferta(among_us).
oferta(league_of_legends).

compatible(fifa23, control).
compatible(call_of_duty, auriculares).
compatible(valorant, mouse_gamer).
compatible(fortnite, teclado_mecanico).
compatible(forza_horizon, volante).
compatible(mario_kart, volante).
compatible(smash_bros, control).

valido_genero(accion).
valido_genero(aventura).
valido_genero(rpg).
valido_genero(deportes).
valido_genero(terror).
valido_genero(estrategia).
valido_genero(simulacion).
valido_genero(carreras).
valido_genero(pelea).

valido_plataforma(pc).
valido_plataforma(xbox).
valido_plataforma(playstation).
valido_plataforma(nintendo).

valido_modo(multijugador).
valido_modo(individual).

leer_genero(G) :-
    repeat,
    write('Genero (accion, aventura, rpg, deportes, terror, estrategia, simulacion, carreras, pelea): '),
    read(G),
    (valido_genero(G) -> true ;
        write('Genero invalido'), nl, fail).

leer_plataforma(P) :-
    repeat,
    write('Plataforma (pc, xbox, playstation, nintendo): '),
    read(P),
    (valido_plataforma(P) -> true ;
        write('Plataforma invalida'), nl, fail).

leer_modo(M) :-
    repeat,
    write('Modo (multijugador, individual): '),
    read(M),
    (valido_modo(M) -> true ;
        write('Modo invalido'), nl, fail).

puntaje(Juego, Puntos) :-
    videojuego(Juego, Genero, Plataforma, Precio, Modo, EdadMin),
    pref_genero(G),
    pref_plataforma(P),
    pref_presupuesto(Pres),
    pref_modo(M),
    pref_edad(E),

    (Genero = G -> P1 = 3 ; P1 = 0),
    (Plataforma = P -> P2 = 2 ; P2 = 0),
    (Precio =< Pres -> P3 = 2 ; P3 = -5),
    (Modo = M -> P4 = 2 ; P4 = 0),
    (E >= EdadMin -> P5 = 1 ; P5 = -10),
    (oferta(Juego) -> P6 = 2 ; P6 = 0),

    (   historial(H),
        videojuego(H, Genero, _, _, _, _)
    ->  P7 = 2
    ;   P7 = 0
    ),

    Puntos is P1 + P2 + P3 + P4 + P5 + P6 + P7.

explicacion(Juego) :-
    write('Motivos:'), nl,
    (oferta(Juego) -> write('- En oferta'), nl ; true),
    (historial(H),
     videojuego(H, Genero, _, _, _, _),
     videojuego(Juego, Genero, _, _, _, _) ->
        write('- Similar a juegos que jugaste'), nl ; true).

recomendar :-
    findall(P-J, puntaje(J, P), Lista),
    sort(Lista, Ordenada),
    reverse(Ordenada, Mejor),
    mostrar(Mejor, 5).

mostrar(_, 0).
mostrar([], _).
mostrar([P-J|R], N) :-
    write('🎮 '), write(J), write(' | Puntaje: '), write(P), nl,
    explicacion(J), nl,
    N1 is N - 1,
    mostrar(R, N1).

ingresar :-
    limpiar,
    leer_genero(G), assert(pref_genero(G)),
    leer_plataforma(P), assert(pref_plataforma(P)),
    write('Presupuesto: '), read(Pr), assert(pref_presupuesto(Pr)),
    leer_modo(M), assert(pref_modo(M)),
    write('Edad: '), read(E), assert(pref_edad(E)),

    write('¿Deseas ingresar un juego previo? (si/no): '),
    read(Resp),
    ( Resp = si ->
        write('Ingresa el juego: '),
        read(H),
        assert(historial(H))
    ; true ).

inicio :-
    ingresar,
    nl, write('===== RECOMENDACIONES ====='), nl,
    recomendar.

limpiar :-
    retractall(pref_genero(_)),
    retractall(pref_plataforma(_)),
    retractall(pref_presupuesto(_)),
    retractall(pref_modo(_)),
    retractall(pref_edad(_)),
    retractall(historial(_)).