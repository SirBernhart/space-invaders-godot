class_name PlayerLivesView extends Node


@export var player_lives_icon_scene: PackedScene

var player_life_icons: Array[Node]


func setup(lives_count: int, player_lives: PlayerLives) -> void:
	player_life_icons.clear()
	var life_icons = get_children()
	for icon in life_icons:
		icon.queue_free()
	
	_update_lives_icons(lives_count)

func _on_player_lives_on_lives_changed(current_amount: int) -> void:
	_update_lives_icons(current_amount)

func _update_lives_icons(current_lives: int) -> void:
	var lives_difference = abs(current_lives - player_life_icons.size())
	
	for i in lives_difference:
		if current_lives > player_life_icons.size():
			var icon_instance = player_lives_icon_scene.instantiate()
			player_life_icons.append(icon_instance)
			add_child(icon_instance)
		else:
			var icon_to_destroy = player_life_icons[-1]
			player_life_icons.pop_back()
			icon_to_destroy.queue_free()
