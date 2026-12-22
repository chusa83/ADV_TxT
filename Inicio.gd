extends Control

# class member variables go here, for example:
# var a = 2
# var b = "textvar"
#export(String) sceneToLoad

#func _process(delta):
#	# Called every frame. Delta is time since last frame.
#	# Update game logic here.
#	pass
const CIELO_PARTIDA = preload("res://assets/Background/cielo_partida.tres")
const SALIDA = 0.6  # segundos de fundido al empezar la partida

static var desde_submenu = false  # al volver de un submenú no hay fundido

func _ready():
	Botones.enfocar($Menu/HBoxContainer/VBoxContainer/BtnInicio)
	if not desde_submenu:
		$ColorRect.show()
		$ColorRect/AnimationPlayer.play("FadeIn")
		$ColorRect/AnimationPlayer.advance(0)  # que el primer fotograma ya salga tapado
	desde_submenu = false


func _ir_a_submenu(escena):
	desde_submenu = true
	get_tree().change_scene_to_file(escena)


func _on_BtnControles_pressed():
	_ir_a_submenu('res://Controles.tscn')


func _on_BtnInicio_pressed():
	# El texto se desvanece y las estrellas bajan al brillo de la partida. El fondo se mueve
	# igual en las dos escenas, así que el cambio no se nota.
	$ColorRect.show()
	$ColorRect.mouse_filter = MOUSE_FILTER_STOP  # tapa los botones: ya no se puede elegir otra cosa
	get_viewport().gui_release_focus()
	var cielo = $"8bitspace".material.duplicate()  # copia, para no dejar atenuado el menú
	$"8bitspace".material = cielo
	var brillo = CIELO_PARTIDA.get_shader_parameter("intensidad")
	var fundido = create_tween().set_parallel()
	fundido.tween_property($Menu, "modulate:a", 0.0, SALIDA)
	fundido.tween_method(func(v): cielo.set_shader_parameter("intensidad", v), 1.0, brillo, SALIDA)
	await fundido.finished
	await get_tree().process_frame  # sin esto se ve un fotograma gris entre las dos escenas
	get_tree().change_scene_to_file('res://Game.tscn')

func _on_BtnBibliografia_pressed():
	_ir_a_submenu('res://Bibliografia.tscn')

func _on_BtnCreditos_pressed():
	_ir_a_submenu('res://Credits.tscn')
