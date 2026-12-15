extends Node2D

var meteoros = [
	preload("res://assets/Asteroides/Meteoros/Meteoro1.tscn"),
	preload("res://assets/Asteroides/Meteoros/Meteoro2.tscn"),
	preload("res://assets/Asteroides/Meteoros/Meteoro3.tscn"),
	preload("res://assets/Asteroides/Meteoros/Meteoro4.tscn"),
	preload("res://assets/Asteroides/Meteoros/Meteoro5.tscn"),
	preload("res://assets/Asteroides/Meteoros/Meteoro6.tscn"),
	preload("res://assets/Asteroides/Meteoros/Meteoro7.tscn"),
	preload("res://assets/Asteroides/Meteoros/Meteoro8.tscn"),
]

@onready var jugador = get_tree().current_scene.find_child("jugador")

@export var level = 0
@export var meteorospornivel = 1
@export var saferadius = 200
@export var maxSpeed = 150
@export var minSpeed = 50

func _process(_delta):
	if get_child_count() == 0 and is_instance_valid(jugador):
		level += 1
		var avoid = jugador.position
		var viewport = get_viewport().get_visible_rect().size
		for i in range(level*meteorospornivel):
			var child = meteoros.pick_random().instantiate()
			var where = avoid
			while (where-avoid).length() <= saferadius:
				where.x = randf_range(0, viewport.x)
				where.y = randf_range(0, viewport.y)
			child.position = where
			var angle = randf() * PI * 2
			var speed = randf_range(minSpeed, maxSpeed)
			child.linear_velocity = Vector2(speed, 0).rotated(angle)
			add_child(child)
