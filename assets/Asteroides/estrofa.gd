extends "res://Weightless.gd"
# Una estrofa (o un fragmento de ella) que flota como asteroide.
# Al recibir un disparo, la estrofa se rompe en sus versos;
# cada verso destruido suma una letra al poema del jugador.

signal explode

const ESCENA = preload("res://assets/Asteroides/Estrofa.tscn")
const TAMANO_LETRA = 16

var versos = []          # versos que muestra este cuerpo
var es_fragmento = false
var explode_force = 100

func _ready():
	var label = $Texto
	label.text = "\n".join(versos)
	label.add_theme_font_size_override("font_size", TAMANO_LETRA)
	tamano = label.get_minimum_size()
	label.size = tamano
	label.position = -tamano / 2
	var forma = RectangleShape2D.new()
	forma.size = tamano
	$Colision.shape = forma
	mass = 0.2 if es_fragmento else 2.0
	explode.connect(_explode, CONNECT_DEFERRED)

func _explode():
	if is_queued_for_deletion():
		return
	Sonido.tocar("verso" if es_fragmento else "estrofa")
	if es_fragmento:
		var puntaje = get_tree().current_scene.get_node_or_null("UI/Label")
		if puntaje:
			puntaje._punto()
	else:
		_romper()
	queue_free()

func _romper():
	# Un fragmento por verso, en su lugar dentro de la estrofa,
	# cada uno empujado en una dirección distinta (repartidas en círculo).
	var alto_linea = tamano.y / versos.size()
	var giro = randf() * TAU
	for i in versos.size():
		var fragmento = ESCENA.instantiate()
		fragmento.versos = [versos[i]]
		fragmento.es_fragmento = true
		var desplazamiento = Vector2(0, (i + 0.5) * alto_linea - tamano.y / 2).rotated(rotation)
		var direccion = Vector2.RIGHT.rotated(giro + TAU * i / versos.size())
		fragmento.position = position + desplazamiento
		fragmento.rotation = rotation
		fragmento.linear_velocity = linear_velocity + direccion * explode_force
		get_parent().add_child(fragmento)
