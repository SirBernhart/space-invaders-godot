extends Node

var current_scene: Node

func _ready() -> void:
	current_scene = get_child(0)
	current_scene.on_scene_change_requested.connect(switch_scenes)

func switch_scenes(new_scene: PackedScene) -> void:
	current_scene.queue_free()
	current_scene = new_scene.instantiate()
	add_child(current_scene)
	
	current_scene.on_scene_change_requested.connect(switch_scenes)
