extends RigidBody2D
# Cuerpo sin gravedad que reaparece por el borde opuesto de la pantalla.
# La velocidad tiene tope: con rebote total (bounce = 1) los choques entre
# cuerpos, y sobre todo reaparecer encima de otro, pueden sumar energía sin límite.

const VELOCIDAD_MAXIMA = 250.0
const GIRO_MAXIMO = 3.0  # radianes por segundo
const VELOCIDAD_BORDE = 40.0  # mínima para cruzar un borde

var tamano = Vector2.ZERO
@onready var viewport = get_viewport().get_visible_rect().size

func _integrate_forces(state):
	state.linear_velocity = state.linear_velocity.limit_length(VELOCIDAD_MAXIMA)
	state.angular_velocity = clamp(state.angular_velocity, -GIRO_MAXIMO, GIRO_MAXIMO)
	var trans = state.get_transform()
	var v = state.linear_velocity
	# Mitad del espacio que ocupa el cuerpo girado: se reaparece justo al dejar de verse.
	var x = trans.x.abs() * tamano.x / 2
	var y = trans.y.abs() * tamano.y / 2
	var mitad = x + y
	for eje in 2:
		var pos = trans.origin[eje]
		if pos >= 0 and pos <= viewport[eje]:
			continue
		# Con el centro fuera, tiene que seguir cruzando el borde: si no, podría quedarse
		# escondido para siempre y la siguiente tanda no llegaría nunca.
		if absf(v[eje]) < VELOCIDAD_BORDE:
			v[eje] = VELOCIDAD_BORDE if v[eje] > 0 or (v[eje] == 0 and pos < 0) else -VELOCIDAD_BORDE
		if pos < -mitad[eje] and v[eje] < 0:
			trans.origin[eje] = viewport[eje] + mitad[eje]
		elif pos > viewport[eje] + mitad[eje] and v[eje] > 0:
			trans.origin[eje] = -mitad[eje]
	state.linear_velocity = v
	state.set_transform(trans)
