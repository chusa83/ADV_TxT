extends "res://PantallaMenu.gd"

func _ready():
	agregar("Dirección", "Alejandro Corredor Parra")
	agregar("Programación", "Alejandro Corredor Parra\nNicolás\nAgar3s")
	agregar("Música", "Mist City by Section7 at OpenGameArt (CC BY 4.0), recortada\nNova by SpringySpringo (CC0)")
	agregar("Percusión y efectos", "Laniakea Sounds")
	agregar("Nave", "Pen by Filippo Lessio from the Noun Project")
	agregar("Fuente", "5x7 Pixel Monospace by jayiscool (CC BY-SA 3.0)")
	agregar("Uso de IA", "Parte del código y la migración a Godot 4 se hicieron con asistencia de Claude, un modelo de IA de Anthropic. La idea, el diseño, el poema y la selección de estrofas son de los autores.")
	agregar("Versión", ProjectSettings.get_setting("application/config/version"))
	Botones.enfocar($BtnVolver)
