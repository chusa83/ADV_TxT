extends Node
# Música de los menús: sigue sonando al pasar de uno a otro y se apaga al entrar en la partida.

const MENUS = ["res://Inicio.tscn", "res://Controles.tscn", "res://Bibliografia.tscn", "res://Credits.tscn"]
const FUNDIDO = 0.8  # segundos

var reproductor = AudioStreamPlayer.new()
var fundido

func _ready():
	reproductor.stream = preload("res://assets/audio/musica/menu.mp3")
	reproductor.stream.loop = true
	add_child(reproductor)
	get_tree().scene_changed.connect(_on_scene_changed)
	_on_scene_changed.call_deferred()  # la primera escena puede no emitir la señal


func _on_scene_changed():
	var escena = get_tree().current_scene
	var en_menu = escena != null and escena.scene_file_path in MENUS
	if fundido:
		fundido.kill()
	if en_menu:
		reproductor.volume_db = 0.0
		if not reproductor.playing:
			reproductor.play()
	elif reproductor.playing:
		fundido = create_tween()
		fundido.tween_property(reproductor, "volume_db", -60.0, FUNDIDO)
		fundido.tween_callback(reproductor.stop)
