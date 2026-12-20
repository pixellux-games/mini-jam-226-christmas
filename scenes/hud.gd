extends CanvasLayer

@export var full_heart: Texture2D
@export var empty_heart: Texture2D

func _process(delta: float) -> void:
	Game.time_left -= delta
	var time = int(Game.time_left)
	get_node("TimeLabel").text = "%d:%02d" % [time / 60, time % 60]
	get_node("ScoreLabel").text = "Score: " + str(Game.score)
	for i in range(3):
		if i < Game.lives:
			get_node("Hearts").get_child(i).texture = full_heart
		else:
			get_node("Hearts").get_child(i).texture = empty_heart
	if Game.time_left <= 0:
		get_tree().change_scene_to_file("res://scenes/game_over.tscn")
