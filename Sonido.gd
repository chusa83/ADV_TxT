extends Node
# Efectos de sonido y volumen de los canales Musica y Efectos, que se guarda entre partidas.

const AJUSTES = "user://ajustes.cfg"
const CANALES = ["Musica", "Efectos"]
const EFECTOS = ["disparo", "verso", "estrofa", "colision", "muerte", "oleada", "pasar", "pulsar"]
const CARPETA = "res://assets/audio/efectos/%s.wav"

var reproductores = {}
var ajustes = ConfigFile.new()


func _ready():
	ajustes.load(AJUSTES)  # si no existe todavía, quedan los valores por defecto
	for canal in CANALES:
		_aplicar(canal, volumen(canal))
	for efecto in EFECTOS:
		var ruta = CARPETA % efecto
		if not ResourceLoader.exists(ruta):
			continue  # no están en el repositorio (ver .gitignore)
		var variado = AudioStreamRandomizer.new()  # cambia un poco el tono para que no canse
		variado.add_stream(0, load(ruta))
		variado.random_pitch = 1.06
		var reproductor = AudioStreamPlayer.new()
		reproductor.stream = variado
		reproductor.bus = "Efectos"
		reproductor.max_polyphony = 4
		add_child(reproductor)
		reproductores[efecto] = reproductor


func tocar(efecto):
	if efecto in reproductores:
		reproductores[efecto].play()


func volumen(canal):
	return clampf(float(ajustes.get_value("volumen", canal, 1.0)), 0.0, 1.0)


func cambiar_volumen(valor, canal):
	_aplicar(canal, valor)
	ajustes.set_value("volumen", canal, valor)
	ajustes.save(AJUSTES)


func _aplicar(canal, valor):
	# Al cuadrado: así el recorrido del deslizador se percibe más parejo.
	AudioServer.set_bus_volume_linear(AudioServer.get_bus_index(canal), valor * valor)
