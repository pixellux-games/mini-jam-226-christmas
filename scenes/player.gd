extends CharacterBody2D

@export var character_speed: float = 80.0

func _physics_process(_delta: float) -> void:
	var move_direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = move_direction * character_speed
	move_and_slide()
