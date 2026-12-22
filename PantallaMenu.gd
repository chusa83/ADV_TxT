extends Control
# Plantilla de Controles, Bibliografía y Créditos: título, panel con datos en dos columnas y Volver.

const ANCHO_ETIQUETA = 290
const ANCHO_TEXTO = 550
const VELOCIDAD = 600.0  # píxeles por segundo al desplazar con las flechas

@onready var datos = $Lista/Datos


func _process(delta):
	$Lista.scroll_vertical += roundi(Input.get_axis("ui_up", "ui_down") * VELOCIDAD * delta)


func agregar(etiqueta, contenido):
	# contenido: un texto o un control ya creado (por ejemplo, un deslizador).
	datos.add_child(_texto(etiqueta, ANCHO_ETIQUETA, "Etiqueta"))
	datos.add_child(_texto(contenido, ANCHO_TEXTO) if contenido is String else contenido)


func _texto(texto, ancho, variacion = ""):
	var label = Label.new()
	label.text = texto
	label.theme_type_variation = variacion
	label.custom_minimum_size.x = ancho
	label.autowrap_mode = TextServer.AUTOWRAP_WORD
	label.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	return label


func _on_BtnVolver_pressed():
	get_tree().change_scene_to_file("res://Inicio.tscn")
