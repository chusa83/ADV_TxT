# ADV_TxT

Juego que mezcla Asteroids y snake dentro de un poema. Los asteroides son estrofas de la tradición poética sobre qué es la poesía (ars poética). Al destruirlas se rompen en versos y palabras, y el jugador va ganando letras para componer un poema nuevo, predeterminado. Cada nivel es un verso de ese poema. El jefe final es el poema terminado, que por ser ajeno al jugador también debe ser reemplazado.

## Estado actual

- Motor: Godot 4.8 (migrado desde Godot 3.x en diciembre de 2026).
- Implementado: nave con inercia y disparo, mapa que se envuelve en los bordes, estrofas que se rompen en fragmentos, contador de letras básico, vidas y pantalla de muerte, menú, controles y créditos.
- Pendiente: cola tipo snake, niveles ligados a los versos del poema destino, jefe final, carga de estrofas desde los CSV.

## Estructura

- `Inicio.tscn`: escena principal (menú).
- `Game.tscn`, `level.gd`: partida y generación de estrofas.
- `assets/Asteroides/`: estrofas (`Meteoros/`), fragmentos (`Pedazos/`) y textos fuente (`textos/`).
- `assets/Asteroides/textos/Poema ADV_TxT.txt`: poema destino.
- `assets/personaje/`, `assets/Proyectil/`: nave y disparo. Los `.xcf` son los originales de GIMP.

## Ejecutar

Abrir `project.godot` con Godot 4.8 o posterior y ejecutar la escena principal.

Los ejecutables exportados no se versionan. Se publican como GitHub Releases.
