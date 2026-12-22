extends "res://PantallaMenu.gd"
# Lista la referencia de cada estrofa usada en el juego, tomada del CSV.

func _ready():
	for estrofa in Corpus.estrofas:
		agregar(estrofa["autor"], Corpus.referencia(estrofa))
	Botones.enfocar($BtnVolver)
