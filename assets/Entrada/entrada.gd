extends Node2D
# Entrada de la nave: puntos sueltos giran hacia su sitio, se juntan en un destello y aparece.
# Mientras dura, no se puede jugar ni salen estrofas.

const IMPACTO = preload("res://assets/Impacto/impacto.gd")
const DURACION = 1.6
const PIXEL = 4  # tamaño de los puntos de las estrellas del fondo

var edad = 0.0
var puntos = []

@onready var nave = get_parent().get_node("jugador")
@onready var nivel = get_parent().get_node("Level")


func _ready():
	nave.hide()
	nave.process_mode = PROCESS_MODE_DISABLED
	nivel.process_mode = PROCESS_MODE_DISABLED
	position = nave.position
	for i in 40:
		puntos.append({"desde": Vector2.RIGHT.rotated(randf() * TAU) * randf_range(180, 620), "espera": randf() * 0.35})


func _process(delta):
	edad += delta
	if edad >= DURACION:
		_empezar()
	queue_redraw()


func _empezar():
	nave.show()
	nave.process_mode = PROCESS_MODE_INHERIT
	nivel.process_mode = PROCESS_MODE_INHERIT
	var destello = IMPACTO.new()
	destello.position = position
	destello.fuerza = 1.6
	get_parent().add_child(destello)
	queue_free()


func _draw():
	var t = minf(edad / DURACION, 1.0)
	for p in puntos:
		var s = clampf((t - p.espera) / 0.65, 0.0, 1.0)
		var pos = p.desde.rotated(s * 0.9) * (1.0 - s * s * s)
		var color = Color(1, 1, 1, minf(1.0, t * 4.0) * (0.4 + 0.6 * s))
		draw_rect(Rect2((pos / 2).round() * 2 - Vector2.ONE * PIXEL / 2, Vector2.ONE * PIXEL), color)
