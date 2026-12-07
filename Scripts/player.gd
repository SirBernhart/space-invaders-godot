extends Node2D

@export var move_speed: float = 5
@export var bullet_scene: PackedScene
@export var screen_limit_detector: Node2D

var can_fire: bool = true

signal on_player_death()

func _ready() -> void:
	move_speed *= 100

func _process(delta: float) -> void:
	# Movement
	if Input.is_action_pressed("move_right"):
		if !screen_limit_detector.is_on_right_limit:
			position.x += move_speed * delta
	elif Input.is_action_pressed("move_left"):
		if !screen_limit_detector.is_on_left_limit:
			position.x -= move_speed * delta 
	
	# Shooting
	if Input.is_action_pressed("fire") and can_fire:
		var new_bullet: Node2D = bullet_scene.instantiate()
		get_parent().add_child(new_bullet)
		new_bullet.position = position
		new_bullet.tree_exited.connect(toggle_can_fire)
		toggle_can_fire()

func toggle_can_fire():
	can_fire = !can_fire


func _on_area_2d_area_entered(area: Area2D) -> void:
	on_player_death.emit()
	queue_free()
