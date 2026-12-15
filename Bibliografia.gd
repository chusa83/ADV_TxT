extends "res://Inicio.gd"
# Lista la referencia de cada estrofa usada en el juego, tomada del CSV.

func _ready():
	var lineas = []
	for estrofa in Corpus.estrofas:
		lineas.append(Corpus.referencia(estrofa))
	$Lista/Texto.text = "\n\n".join(lineas)
