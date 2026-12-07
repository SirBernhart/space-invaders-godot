extends Node

@export var level_scene : PackedScene
@export var score : Score
@export var player_lives : PlayerLives
@export var level_instance : Level


func _ready() -> void:
	_setup_new_level()
	player_lives.setup_lives()

func _setup_new_level() -> void:
	if is_instance_valid(level_instance):
		level_instance.queue_free()
		
	level_instance = level_scene.instantiate()
	add_child(level_instance)
	level_instance.on_level_over.connect(_handle_on_level_over)
	level_instance.on_score_increase_request.connect(_handle_on_score_increase_request)


func _handle_on_level_over(player_won: bool) -> void:
	if !player_won :
		var remaining_lives: int = player_lives.decrement_lives()
		if remaining_lives <= 0:
			# TODO: Implement correct game over flow (show screens)
			print("GAME OVER! Resetting...")
			player_lives.setup_lives()
			score.reset_score()
	else:
		print("VICTORY! Going to next level...")
		player_lives.increment_lives()
			
	_setup_new_level()
	

func _handle_on_score_increase_request(score_increase: bool) -> void:
	score.increase_score(score_increase)
