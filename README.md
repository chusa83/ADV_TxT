# ADV_TxT

Juego que mezcla Asteroids y snake dentro de un poema. Los asteroides son estrofas de la tradición poética sobre qué es la poesía (ars poética). Al destruirlas se rompen en versos y palabras, y el jugador va ganando letras para componer un poema nuevo, predeterminado. Cada nivel es un verso de ese poema. El jefe final es el poema terminado, que por ser ajeno al jugador también debe ser reemplazado.

## Estado actual

- Motor: Godot 4.8 (migrado desde Godot 3.x en diciembre de 2026).
- Resolución base: 1280x720 (16:9). La ventana arranca maximizada y se escala manteniendo la proporción; F11 o Alt+Enter alternan pantalla completa.
- Implementado: nave con inercia y disparo, mapa que se envuelve en los bordes, estrofas que se rompen en versos, contador de letras básico, vidas y pantalla de muerte, menú, controles, bibliografía y créditos.
- Pendiente: cola tipo snake, niveles ligados a los versos del poema destino, jefe final.

## Estructura

- `Inicio.tscn`: escena principal (menú).
- `PantallaMenu.tscn`: plantilla de Controles, Bibliografía y Créditos (título, panel en dos columnas y Volver). Los tamaños y colores están en `assets/Temas/menu.tres`: título 64, opciones 48 y texto 32.
- `Game.tscn`, `level.gd`: partida y generación de estrofas.
- `assets/Asteroides/Estrofa.tscn`, `estrofa.gd`: estrofa que flota como asteroide y se rompe en sus versos.
- `assets/Asteroides/textos/estrofas.csv`: las estrofas y sus datos bibliográficos (ver abajo).
- `Corpus.gd`: autoload que lee el CSV; lo usan la partida y `Bibliografia.tscn`.
- `assets/Asteroides/textos/Poema ADV_TxT.txt`: poema destino.
- `Musica.gd`: autoload de la música: Mist City en los menús y Nova en la partida, con capas que reaccionan al número de textos y a las vidas. Las capas (`assets/audio/musica/kit/`) usan samples de Laniakea Sounds y no están en el repositorio; sin ellas suena solo Nova.
- `Sonido.gd`: autoload de los efectos y del volumen de música y efectos, que se ajusta en Controles y se guarda en `user://ajustes.cfg`. Los efectos (`assets/audio/efectos/`) también salen del kit de Laniakea y no están en el repositorio.
- `assets/personaje/`, `assets/Proyectil/`: nave y disparo. Los `.xcf` son los originales de GIMP.

## Agregar estrofas

Agregar una fila a `assets/Asteroides/textos/estrofas.csv` con las columnas:

- `texto`: la estrofa, con ` / ` entre versos. Cada verso es un fragmento al romperla.
- `autor`, `titulo` (del poema), `obra` (libro), `anio`, `traduccion`: aparecen en la pantalla de bibliografía. Los campos vacíos se omiten.

## Ejecutar

Abrir `project.godot` con Godot 4.8 o posterior y ejecutar la escena principal.

Los ejecutables exportados no se versionan. Se publican como GitHub Releases.
