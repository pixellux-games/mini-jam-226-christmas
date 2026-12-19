extends CharacterBody2D

@export var character_speed: float = 80.0
@export var present_scene: PackedScene

func _physics_process(_delta: float) -> void:
	var move_direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = move_direction * character_speed
	move_and_slide()
	if Input.is_action_just_pressed("shoot"):
		var new_present = present_scene.instantiate()
		new_present.present_direction = (get_global_mouse_position() - global_position).normalized()
		new_present.global_position = global_position
		get_parent().add_child(new_present)
