extends "res://PantallaMenu.gd"

func _ready():
	agregar("Avanzar", "Flecha arriba")
	agregar("Girar", "Flechas laterales")
	agregar("Disparar", "Espacio")
	agregar("Música", _deslizador("Musica"))
	agregar("Efectos", _deslizador("Efectos"))
	Botones.enfocar(datos.get_node("Musica"))


func _deslizador(canal):
	var deslizador = HSlider.new()
	deslizador.name = canal
	deslizador.max_value = 1.0
	deslizador.step = 0.1
	deslizador.custom_minimum_size.x = ANCHO_TEXTO
	deslizador.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	deslizador.value = Sonido.volumen(canal)
	deslizador.value_changed.connect(Sonido.cambiar_volumen.bind(canal))
	if canal == "Efectos":
		deslizador.value_changed.connect(func(_valor): Sonido.tocar("verso"))  # muestra del volumen
	return deslizador
