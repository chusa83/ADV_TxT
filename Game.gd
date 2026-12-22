extends Node2D

const ENTRADA = preload("res://assets/Entrada/entrada.gd")


func _ready():
	add_child(ENTRADA.new())
	$UI.modulate.a = 0.0
	create_tween().tween_property($UI, "modulate:a", 1.0, ENTRADA.DURACION)
