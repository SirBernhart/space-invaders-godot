class_name Level extends Node

@export var aliens : Aliens

signal on_level_over(player_won : bool)
signal on_score_increase_request(score: int)


func _ready() -> void:
	aliens.all_aliens_died.connect(_on_all_aliens_dead)
	aliens.alien_rewarded_score.connect(_on_alien_rewarded_score)


func _on_alien_rewarded_score(score: int) -> void:
	on_score_increase_request.emit(score)

func _on_all_aliens_dead() -> void:
	on_level_over.emit(true)


func _on_player_on_player_death() -> void:
	on_level_over.emit(false)
