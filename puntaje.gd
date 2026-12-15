@tool
extends Label

@export var puntaje = -1: set = _set_score
var puntajeTexto = "Verso: "
var verso = "Todo canto nuevo / Es la conquista de otros cantos."


func _ready():
	_set_score(puntaje)

func _set_score(valor):
	puntaje = valor
	# Agrega la siguiente letra del verso mientras queden letras.
	if puntaje >= 0 and puntaje < verso.length():
		puntajeTexto += verso[puntaje]
	text = puntajeTexto

func _punto():
	puntaje += 1
