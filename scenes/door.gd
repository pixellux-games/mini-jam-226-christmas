extends Area2D

@export var teleport: Node2D

func _ready() -> void:
	body_entered.connect(_entered)

func _entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.global_position = teleport.global_position
