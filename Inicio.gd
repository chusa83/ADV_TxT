extends Control

# class member variables go here, for example:
# var a = 2
# var b = "textvar"
#export(String) sceneToLoad

#func _process(delta):
#	# Called every frame. Delta is time since last frame.
#	# Update game logic here.
#	pass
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
	get_tree().change_scene_to_file('res://Game.tscn')
	pass # replace with function body

func _on_BtnBibliografia_pressed():
	_ir_a_submenu('res://Bibliografia.tscn')

func _on_BtnCreditos_pressed():
	_ir_a_submenu('res://Credits.tscn')
