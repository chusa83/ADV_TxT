extends Node2D

const ESTROFA = preload("res://assets/Asteroides/Estrofa.tscn")

@onready var jugador = get_tree().current_scene.find_child("jugador")

@export var level = 0
@export var meteorospornivel = 1
@export var saferadius = 200
@export var maxSpeed = 150
@export var minSpeed = 50

func _process(_delta):
	if get_child_count() == 0 and is_instance_valid(jugador):
		level += 1
		Sonido.tocar("oleada")
		var avoid = jugador.position
		var viewport = get_viewport().get_visible_rect().size
		for i in range(level*meteorospornivel):
			var child = ESTROFA.instantiate()
			child.versos = Corpus.estrofas.pick_random()["versos"]
			var where = avoid
			while (where-avoid).length() <= saferadius:
				where.x = randf_range(0, viewport.x)
				where.y = randf_range(0, viewport.y)
			child.position = where
			var angle = randf() * PI * 2
			var speed = randf_range(minSpeed, maxSpeed)
			child.linear_velocity = Vector2(speed, 0).rotated(angle)
			add_child(child)
