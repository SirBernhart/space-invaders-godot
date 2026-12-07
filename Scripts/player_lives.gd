class_name PlayerLives extends Node

@export var player_lives_view: PlayerLivesView
@export var max_lives: int = 3

var current_lives : int

signal on_lives_changed (current_amount : int)


func setup_lives() -> void:
	current_lives = max_lives
	player_lives_view.setup(max_lives, self)

func decrement_lives() -> int:
	current_lives -= 1
	print("PLAYER DIED! Lives: %s" % current_lives)
	on_lives_changed.emit(current_lives)
	return current_lives

func increment_lives() -> void:
	current_lives +=1
	on_lives_changed.emit(current_lives)
	print("Player gained 1 life! Current: %s" % current_lives)
