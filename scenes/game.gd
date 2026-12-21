extends Node

var score: int = 0
var lives: int = 3
var time_left: float = 180.0

func reset() -> void:
	lives = 3
	score = 0
	time_left = 180.0
