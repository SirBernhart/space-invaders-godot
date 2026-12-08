extends Node

@export var player_run_scene: PackedScene

signal on_scene_change_requested(new_scene: PackedScene)


func _on_play_button_pressed() -> void:
	on_scene_change_requested.emit(player_run_scene)
