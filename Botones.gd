extends Node
# Subraya el texto de cualquier Button (con un Label dentro) al pasar el ratón o al tener el foco,
# y le pone sonido.

func _enter_tree():  # en _ready ya sería tarde para los botones de la primera escena
	get_tree().node_added.connect(_on_node_added)


func _on_node_added(n):
	if not n is Button:
		return
	n.mouse_entered.connect(_marcar.bind(n, true))
	n.mouse_exited.connect(_marcar.bind(n, false))
	n.focus_entered.connect(_enfocar.bind(n))
	n.pressed.connect(Sonido.tocar.bind("pulsar"))
	n.focus_exited.connect(n.queue_redraw)
	n.draw.connect(_subrayar.bind(n))


func _marcar(boton, encima):
	boton.set_meta("encima", encima)
	if encima:
		Sonido.tocar("pasar")
	boton.queue_redraw()


func _enfocar(boton):
	if not boton.get_meta("encima", false):  # con el ratón ya sonó al entrar
		Sonido.tocar("pasar")
	boton.queue_redraw()


func _subrayar(boton):
	if not (boton.get_meta("encima", false) or boton.has_focus()):
		return
	var label = _label(boton)
	if label == null:
		return
	var fuente = label.get_theme_font("font")
	var tam = label.get_theme_font_size("font_size")
	var ancho = fuente.get_string_size(label.text, HORIZONTAL_ALIGNMENT_LEFT, -1, tam).x
	var x = label.position.x
	if label.horizontal_alignment == HORIZONTAL_ALIGNMENT_CENTER:
		x += (label.size.x - ancho) / 2
	elif label.horizontal_alignment == HORIZONTAL_ALIGNMENT_RIGHT:
		x += label.size.x - ancho
	var y = label.position.y + fuente.get_ascent(tam) + tam / 8.0  # un "píxel" de la fuente bajo la línea base
	var grosor = tam / 8.0
	var sombra = Vector2(label.get_theme_constant("shadow_offset_x"), label.get_theme_constant("shadow_offset_y"))
	var linea = Rect2(x, y, ancho, grosor)
	boton.draw_rect(Rect2(linea.position + sombra, linea.size), label.get_theme_color("font_shadow_color"))
	boton.draw_rect(linea, label.get_theme_color("font_color"))


func _label(boton):
	for hijo in boton.get_children():
		if hijo is Label:
			return hijo
	return null
