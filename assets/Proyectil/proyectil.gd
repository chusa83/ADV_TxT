extends RigidBody2D
# Disparo: una vocal al azar que viaja en línea recta y rompe lo que toca.

const VOCALES = "aeiou"
# Cápsula dibujada alrededor de la vocal: tamaño, color de relleno y borde tenue.
const CAPSULA = Vector2(15, 19)  # impar, para que la letra (7x7 px) quede justo al centro
const COLOR_FONDO = Color(0.051, 0.055, 0.133)
const COLOR_BORDE = Color(1, 1, 1, 0.3)
# Con la fuente 5x7 a 24 px, el glifo de una minúscula (7x7 px) no queda en el
# centro de su Label. Este ajuste (medido en pantalla) lo lleva a los píxeles -3..3.
const AJUSTE_LETRA = Vector2(2, -1)

@onready var viewport = get_viewport().get_visible_rect().size
var lifetime = 1.5
var tamano = Vector2.ZERO

func _ready():
	var letra = $Letra
	letra.text = VOCALES[randi() % VOCALES.length()]
	tamano = letra.get_minimum_size()
	letra.size = tamano
	letra.position = -tamano / 2 + AJUSTE_LETRA

func _draw():
	var estilo = StyleBoxFlat.new()
	estilo.bg_color = COLOR_FONDO
	estilo.border_color = COLOR_BORDE
	estilo.set_border_width_all(1)
	estilo.set_corner_radius_all(int(CAPSULA.x / 2))
	draw_style_box(estilo, Rect2(-(CAPSULA - Vector2.ONE) / 2, CAPSULA))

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
