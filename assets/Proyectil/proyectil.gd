extends RigidBody2D
# Disparo: una vocal al azar que viaja en línea recta y rompe lo que toca.

const VOCALES = "aeiou"

@onready var viewport = get_viewport().get_visible_rect().size
var lifetime = 1.5
var tamano = Vector2.ZERO

func _ready():
	var letra = $Letra
	letra.text = VOCALES[randi() % VOCALES.length()]
	tamano = letra.get_minimum_size()
	letra.size = tamano
	letra.position = -tamano / 2

func _integrate_forces(state):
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
			queue_free()

func _process(delta):
	lifetime -= delta
	if lifetime <= 0 :
		queue_free()
