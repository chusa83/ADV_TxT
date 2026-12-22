extends Node2D
# Efecto visual cuando un disparo golpea una estrofa o un verso:
# la cruz del fondo se abre en la estrella de puntos y se deshace en un anillo.

const DURACION = 0.5
const PIXEL = 4  # tamaño de los puntos de las estrellas del fondo

var fuerza = 1.0  # mayor al romper una estrofa entera
var edad = 0.0


func _process(delta):
	edad += delta
	if edad >= DURACION:
		queue_free()
	queue_redraw()


func _draw():
	var t = minf(edad / DURACION, 1.0)
	if t < 0.35:
		var brazo = 3 if t < 0.15 else 2
		for i in range(-brazo, brazo + 1):
			_punto(Vector2(i, 0) * PIXEL, Color.WHITE)
			_punto(Vector2(0, i) * PIXEL, Color.WHITE)
	var color = Color(1, 1, 1, 1.0 - t * t)
	var radio = 64.0 * fuerza * (1.0 - pow(1.0 - t, 3))
	for i in 8:
		var eje = Vector2.RIGHT.rotated(TAU * i / 8)
		_punto(eje * radio, color)
		if i % 2 == 0:
			_punto(eje * radio * 0.6, color)


func _punto(centro, color):
	draw_rect(Rect2((centro / 2).round() * 2 - Vector2.ONE * PIXEL / 2, Vector2.ONE * PIXEL), color)
