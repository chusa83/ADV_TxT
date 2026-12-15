extends RigidBody2D
# Cuerpo sin gravedad que reaparece por el borde opuesto de la pantalla.
# La velocidad tiene tope: con rebote total (bounce = 1) los choques entre
# cuerpos, y sobre todo reaparecer encima de otro, pueden sumar energía sin límite.

const VELOCIDAD_MAXIMA = 250.0
const GIRO_MAXIMO = 3.0  # radianes por segundo

var tamano = Vector2.ZERO
@onready var viewport = get_viewport().get_visible_rect().size

func _integrate_forces(state):
	state.linear_velocity = state.linear_velocity.limit_length(VELOCIDAD_MAXIMA)
	state.angular_velocity = clamp(state.angular_velocity, -GIRO_MAXIMO, GIRO_MAXIMO)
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
