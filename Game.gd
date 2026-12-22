extends Node2D

const ENTRADA = preload("res://assets/Entrada/entrada.gd")


func _ready():
	add_child(ENTRADA.new())
