extends Node2D

@export var min_bonus_alien_interval : float
@export var max_bonus_alien_interval : float
@export var bonus_alien_scene : PackedScene
@export var instantiation_timer : Timer


func _ready() -> void:
	set_new_instantiation_interval()
	
func set_new_instantiation_interval() -> void:
	var interval = randf_range(min_bonus_alien_interval, max_bonus_alien_interval)
	instantiation_timer.start(interval)


func _on_bonus_alien_instantiaion_timer_timeout() -> void:
	var instance : Node2D = bonus_alien_scene.instantiate()
	add_child(instance)
	#var should_move_right randi_range(0,1)
	#var x_move_direction = -1 if  == 0 else 1
	var starting_x
	instance.global_position = Vector2(0, global_position.y)
	instance.setup(1)

	set_new_instantiation_interval()
