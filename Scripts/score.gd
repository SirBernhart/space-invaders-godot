class_name Score extends Node

@export var score_label : Label

var current_score : int = 0


func _ready() -> void:
	update_text()

func reset_score() -> void:
	current_score = 0
	update_text()

func increase_score(amount : int) -> void:
	current_score += amount
	print("Score: %s" % current_score)
	update_text()

func update_text() -> void:
	score_label.text = String.num_int64(current_score)
