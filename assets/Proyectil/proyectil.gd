extends RigidBody2D
# Disparo: una vocal al azar que viaja en línea recta y rompe lo que toca.

const IMPACTO = preload("res://assets/Impacto/impacto.gd")
const VOCALES = "aeiou"
# Círculo dibujado alrededor de la vocal: diámetro, color de relleno y borde tenue.
# Un círculo no tiene orientación, así que no importa que el disparo no gire.
const CIRCULO = Vector2(15, 15)  # impar, para que la letra quede justo al centro
const COLOR_FONDO = Color(0.024, 0.027, 0.067)
const COLOR_BORDE = Color(1, 1, 1, 0.3)
# La fuente 5x7 a 16 px se dibuja a escala 1 (nítida) y sus minúsculas miden 5x5 px,
# pero no quedan en el centro de su Label. Estos ajustes (medidos en pantalla) las
# llevan a los píxeles -2..2. La "i" baja 1 px más para compensar el punto.
const AJUSTE_LETRA = Vector2(1, 0)
const AJUSTE_EXTRA = {"i": Vector2(0, 1)}

@onready var viewport = get_viewport().get_visible_rect().size
var lifetime = 0.9
var tamano = Vector2.ZERO

func _ready():
	var letra = $Letra
	letra.text = VOCALES[randi() % VOCALES.length()]
	tamano = letra.get_minimum_size()
	letra.size = tamano
	letra.position = -tamano / 2 + AJUSTE_LETRA + AJUSTE_EXTRA.get(letra.text, Vector2.ZERO)

func _draw():
	var estilo = StyleBoxFlat.new()
	estilo.bg_color = COLOR_FONDO
	estilo.border_color = COLOR_BORDE
	estilo.set_border_width_all(1)
	estilo.set_corner_radius_all(int(CIRCULO.x / 2))
	draw_style_box(estilo, Rect2(-(CIRCULO - Vector2.ONE) / 2, CIRCULO))

func _integrate_forces(state):
	if is_queued_for_deletion():
		return
	var trans = state.get_transform()
	if (trans.origin.x < -tamano.x/2):
		trans.origin.x += viewport.x + tamano.x
	elif (trans.origin.x > viewport.x + tamano.x/2):
		trans.origin.x -= viewport.x + tamano.x
	elif(trans.origin.y < -tamano.y/2):
		trans.origin.y += viewport.y + tamano.y
	elif (trans.origin.y > viewport.y + tamano.y/2):
		trans.origin.y -= viewport.y + tamano.y
	state.set_transform(trans)
	### Colisión con las estrofas
	for i in range(state.get_contact_count()):
		var contact = state.get_contact_collider_object(i)
		if contact and contact.get_script() and contact.get_script().has_script_signal("explode"):
			contact.emit_signal("explode")
			_impacto(contact, state.get_contact_collider_position(i))
			queue_free()
			return

func _impacto(estrofa, donde):
	var efecto = IMPACTO.new()
	efecto.position = donde
	efecto.fuerza = 1.0 if estrofa.es_fragmento else 1.6
	get_parent().add_child.call_deferred(efecto)

func _process(delta):
	lifetime -= delta
	if lifetime <= 0 :
		queue_free()
