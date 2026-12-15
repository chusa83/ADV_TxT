extends RigidBody2D
# Cuerpo sin gravedad que reaparece por el borde opuesto de la pantalla.

var tamano = Vector2.ZERO
@onready var viewport = get_viewport().get_visible_rect().size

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
