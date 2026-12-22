extends Node
# Música del juego. En los menús suena Mist City. En la partida suena Nova y, encima,
# capas sincronizadas que entran y salen según lo que pasa. Al morir, Nova sigue sola y apagada.

const MENUS = ["res://Inicio.tscn", "res://Controles.tscn", "res://Bibliografia.tscn", "res://Credits.tscn"]
const PARTIDA = "res://Game.tscn"
const MUERTE = "res://Muerte.tscn"
const CAPAS = ["pulso", "lucha", "latido"]  # misma duración exacta que Nova: 32 compases a 105 BPM
const CARPETA_CAPAS = "res://assets/audio/musica/kit/%s.ogg"

# Reacciones: con cuántos textos en pantalla entra cada capa.
const TEXTOS_PULSO = 3
const TEXTOS_LUCHA = 6

const FUNDIDO = 0.8        # segundos, entre pantallas
const FUNDIDO_CAPAS = 3.0  # segundos, entrada y salida de cada capa
const RECUPERACION = 1.5   # segundos que tarda en abrirse el sonido tras un choque

# Corte del filtro en Hz: cuanto más bajo, más ahogada suena la música.
const CORTE_ABIERTO = 20000.0
const CORTE_ULTIMA_VIDA = 700.0
const CORTE_CHOQUE = 200.0

var menu = AudioStreamPlayer.new()
var partida = AudioStreamPlayer.new()
var mezcla = AudioStreamSynchronized.new()
var indices = {}  # capa -> posición en la mezcla
var niveles = {}  # capa -> volumen actual, de 0 a 1
var corte = CORTE_ABIERTO
var vidas = 0

@onready var filtro = AudioServer.get_bus_effect(AudioServer.get_bus_index("Partida"), 0)


func _ready():
	menu.stream = _en_bucle(preload("res://assets/audio/musica/mist_city.ogg"))
	mezcla.stream_count = 1
	mezcla.set_sync_stream(0, _en_bucle(preload("res://assets/audio/musica/nova.ogg")))
	for capa in CAPAS:
		var ruta = CARPETA_CAPAS % capa
		if ResourceLoader.exists(ruta):  # no están en el repositorio (ver .gitignore)
			var i = mezcla.stream_count
			mezcla.stream_count = i + 1
			mezcla.set_sync_stream(i, _en_bucle(load(ruta)))
			indices[capa] = i
			_poner_nivel(capa, 0.0)
	partida.stream = mezcla

	menu.bus = "Musica"
	partida.bus = "Partida"  # canal con filtro que desemboca en Musica

	for reproductor in [menu, partida]:
		reproductor.volume_linear = 0.0
		add_child(reproductor)


func _process(delta):
	var escena = get_tree().current_scene
	if escena == null:
		return  # cambiando de escena
	var ruta = escena.scene_file_path
	_sonar(menu, ruta in MENUS, delta)
	_sonar(partida, ruta == PARTIDA or ruta == MUERTE, delta)
	_reaccionar(escena if ruta == PARTIDA else null, ruta == MUERTE, delta)


func _reaccionar(juego, muerto, delta):
	var textos = 0
	var ultima_vida = false
	if juego:
		textos = juego.get_node("Level").get_child_count()
		var jugador = juego.get_node_or_null("jugador")
		if jugador:
			if jugador.lives < vidas:
				corte = CORTE_CHOQUE
			vidas = jugador.lives
			ultima_vida = vidas <= 1
	else:
		vidas = 0
	var activas = {
		"pulso": textos >= TEXTOS_PULSO,
		"lucha": textos >= TEXTOS_LUCHA,
		"latido": ultima_vida,
	}
	for capa in indices:
		_poner_nivel(capa, move_toward(niveles[capa], 1.0 if activas[capa] else 0.0, delta / FUNDIDO_CAPAS))

	# El oído percibe las frecuencias en octavas: el filtro se mueve en escala logarítmica.
	var meta = CORTE_ULTIMA_VIDA if ultima_vida or muerto else CORTE_ABIERTO
	var paso = log(CORTE_ABIERTO / CORTE_CHOQUE) / RECUPERACION * delta
	corte = exp(move_toward(log(corte), log(meta), paso))
	filtro.cutoff_hz = corte


func _sonar(reproductor, activo, delta):
	if activo and not reproductor.playing:
		reproductor.play()
	reproductor.volume_linear = move_toward(reproductor.volume_linear, 1.0 if activo else 0.0, delta / FUNDIDO)
	if not activo and reproductor.volume_linear == 0.0:
		reproductor.stop()


func _poner_nivel(capa, nivel):
	niveles[capa] = nivel
	mezcla.set_sync_stream_volume(indices[capa], linear_to_db(maxf(nivel, 0.001)))


func _en_bucle(audio):
	audio.loop = true
	return audio
