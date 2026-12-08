extends Node

@export var level_scene : PackedScene
@export var game_over_screen: Control
@export var score : Score
@export var player_lives : PlayerLives
@export var level_instance : Level
@export var main_menu_scene: PackedScene

signal on_scene_change_requested(new_scene: PackedScene)

func _ready() -> void:
	setup_new_run()

func _setup_new_level() -> void:
	if is_instance_valid(level_instance):
		level_instance.queue_free()
		
	level_instance = level_scene.instantiate()
	add_child(level_instance)
	level_instance.on_level_over.connect(_handle_on_level_over)
	level_instance.on_score_increase_request.connect(_handle_on_score_increase_request)


func _handle_on_level_over(player_won: bool) -> void:
	if player_won :
		player_lives.increment_lives()
	else:
		var remaining_lives: int = player_lives.decrement_lives()
		if remaining_lives <= 0:
			game_over_screen.visible = true
			return
			
	_setup_new_level()

func setup_new_run():
	player_lives.setup_lives()
	score.reset_score()
	_setup_new_level()

func _handle_on_score_increase_request(score_increase: int) -> void:
	score.increase_score(score_increase)

func _on_play_again_button_pressed() -> void:
	game_over_screen.visible = false
	setup_new_run()

func _on_main_menu_button_pressed() -> void:
	on_scene_change_requested.emit(main_menu_scene)
