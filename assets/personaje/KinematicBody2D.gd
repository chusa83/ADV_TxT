extends CharacterBody2D

@export var rotation_speed: float = 1.5

@onready var viewport = get_viewport().get_visible_rect().size

var recarga = 0
var proyectil = preload("res://assets/Proyectil/proyectil.tscn")
var max_limite = 200
var min_limite = 0
var aceleracion = 100
var empuje = Vector2(0, 0)
var current_velocity = Vector2(0, 0)
var rotation_dir = 0
var lives = 3
var invul = 0
var invul_time = .4
var velocidad_disparo = 600  # se suma a la de la nave, para que el disparo siempre se aleje de ella
var rebote = 180  # velocidad con que la nave sale despedida al chocar

#movimiento
func get_input():
	rotation_dir = 0
	empuje = Vector2()
	if Input.is_action_pressed('ui_right'):
		rotation_dir += 2
	if Input.is_action_pressed('ui_left'):
		rotation_dir -= 2
	if Input.is_action_pressed('ui_up'):
		empuje.x = aceleracion*cos(rotation)
		empuje.y = aceleracion*sin(rotation)
	#disparo
	if Input.is_action_pressed('ui_select'):
		if recarga <= 0 :
			var disparo = proyectil.instantiate()
			disparo.position = position + Vector2(60,0).rotated(rotation)
			disparo.linear_velocity = Vector2(velocidad_disparo,0).rotated(rotation) + current_velocity
			get_parent().add_child(disparo)
			recarga = .3
			Sonido.tocar("disparo")

#universo de rosquilla
func _envolver_pantalla():
	var size = $jugadorSP.texture.get_size() * $jugadorSP.scale
	var trans = get_transform()
	if (trans.origin.x < -size.x/2):
		trans.origin.x += viewport.x + size.x
	elif (trans.origin.x > viewport.x + size.x/2):
		trans.origin.x -= viewport.x + size.x
	elif(trans.origin.y < -size.y/2):
		trans.origin.y += viewport.y + size.y
	elif (trans.origin.y > viewport.y + size.y/2):
		trans.origin.y -= viewport.y + size.y
	set_transform(trans)

func _on_Area2D_body_shape_entered(_body_rid, body, _body_shape, _area_shape):
	if invul <= 0:
		lives -= 1
		Sonido.tocar("colision")
		invul = invul_time
		# Rebote: la nave sale en dirección contraria a la estrofa, a velocidad moderada.
		var direccion = (global_position - body.global_position).normalized()
		current_velocity = direccion * rebote
		$Timer.start()
		$jugadorSP/AnimationPlayer.play("flash")
		await $Timer.timeout
		$jugadorSP/AnimationPlayer.stop(true)

func _physics_process(delta):
	get_input()
	current_velocity += empuje
	var speed = current_velocity.length()
	if speed < min_limite:
		speed = min_limite
	if speed > max_limite:
		speed = max_limite
	current_velocity = current_velocity.normalized()*speed
	rotation += rotation_dir * rotation_speed * delta
	recarga -= delta
	invul -= delta
	velocity = current_velocity
	move_and_slide()
	_envolver_pantalla()
	if lives <= 0:
		queue_free()
		get_tree().change_scene_to_file("res://Muerte.tscn")
