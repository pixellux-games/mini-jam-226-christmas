extends Control

func _ready() -> void:
	get_node("VBoxContainer/ScoreLabel").text = "Final Score: " + str(Game.score)
	get_node("VBoxContainer/RetryButton").pressed.connect(_on_retry)
	get_node("VBoxContainer/MenuButton").pressed.connect(_on_menu)

func _on_retry() -> void:
	Game.reset()
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func _on_menu() -> void:
	get_tree().change_scene_to_file("res://scenes/title.tscn")
