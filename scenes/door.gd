extends Area2D

@export var teleport: Node2D
@export var camera_area: Rect2

func _ready() -> void:
	body_entered.connect(_entered)

func _entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.global_position = teleport.global_position
		body.reset_physics_interpolation()
		var player_camera = body.get_node("Camera2D")
		player_camera.limit_left = int (camera_area.position.x)
		player_camera.limit_top = int (camera_area.position.y)
		player_camera.limit_right = int (camera_area.end.x)
		player_camera.limit_bottom = int (camera_area.end.y)
		player_camera.reset_smoothing()
