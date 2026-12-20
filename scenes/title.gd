extends Control

func _ready() -> void:
	get_node("VBoxContainer/PlayButton").pressed.connect(_on_play)
	get_node("VBoxContainer/ControlsButton").pressed.connect(_on_controls)
	get_node("ControlsPanel/VBoxContainer/BackButton").pressed.connect(_on_back)

func _on_play() -> void:
	Game.reset()
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func _on_controls() -> void:
	get_node("ControlsPanel").visible = true

func _on_back() -> void:
	get_node("ControlsPanel").visible = false
