extends CharacterBody2D

@export var route: Path2D
@export var patrol_speed: float = 40.0
@export var chase_speed: float = 90.0

var waypoint_index: int = 0
var state: String = "patrol"

func _physics_process(_delta: float) -> void:
	if route == null:
		return
	if state == "patrol":
		var move_position = route.to_global(route.curve.get_point_position(waypoint_index))
		var direction = (move_position - global_position).normalized()
		velocity = direction * patrol_speed
		if global_position.distance_to(move_position) < 4:
			global_position = move_position
			waypoint_index = (waypoint_index + 1) % route.curve.point_count
	get_node("Vision").rotation = velocity.angle()
	move_and_slide()
