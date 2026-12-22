extends Control

func _ready():
	for canal in Sonido.CANALES:
		var deslizador = get_node("Menu/HBoxContainer/VBoxContainer/%s/Volumen" % canal)
		deslizador.value = Sonido.volumen(canal)
		deslizador.value_changed.connect(Sonido.cambiar_volumen.bind(canal))
		if canal == "Efectos":
			deslizador.value_changed.connect(func(_valor): Sonido.tocar("verso"))  # muestra del volumen


func _on_BtnVolver_pressed():
	get_tree().change_scene_to_file('res://Inicio.tscn')
