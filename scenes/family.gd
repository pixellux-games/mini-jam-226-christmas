extends CharacterBody2D

@export var route: Path2D
@export var patrol_speed: float = 40.0
@export var chase_speed: float = 80.0

var waypoint_index: int = 0
var state: String = "patrol"
var target_player: Node2D = null
var lost_time: float = 0.0
var last_seen_position: Vector2
var last_known_position: Array[Vector2] = []
var trail_timer: float = 0.0
var freeze_time: float = 0.0

func _physics_process(delta: float) -> void:
	if route == null:
		return
	if freeze_time > 0:
		freeze_time -= delta
		velocity = Vector2.ZERO
		return
	for body in get_node("TouchZone").get_overlapping_bodies():
		_on_touch(body)
	var ray = get_node("SightRay")
	var seen = false
	for body in get_node("Vision").get_overlapping_bodies():
		if body.is_in_group("player"):
			ray.target_position = to_local(body.global_position)
			ray.force_raycast_update()
			if ray.get_collider() == body:
				state = "chase"
				seen = true
				last_seen_position = body.global_position
				target_player = body
	if state == "patrol":
		var move_position = route.to_global(route.curve.get_point_position(waypoint_index))
		var direction = (move_position - global_position).normalized()
		velocity = direction * patrol_speed
		if global_position.distance_to(move_position) < 4:
			global_position = move_position
			waypoint_index = (waypoint_index + 1) % route.curve.point_count
	elif state == "chase":
		var direction = (last_seen_position - global_position).normalized()
		velocity = direction * chase_speed
		if global_position.distance_to(last_seen_position) < 4:
			velocity = Vector2.ZERO
		trail_timer += delta
		if trail_timer > 0.25:
			last_known_position.append(global_position)
			trail_timer = 0.0
		if seen:
			lost_time = 0.0
		else:
			lost_time += delta
		if lost_time > 2.0:
			state = "return"
			target_player = null
			lost_time = 0.0
	elif state == "return":
		if last_known_position.is_empty():
			state = "patrol"
		else:
			var trail_point = last_known_position.back()
			var direction = (trail_point - global_position).normalized()
			velocity = direction * patrol_speed
			if global_position.distance_to(trail_point) < 4:
				last_known_position.pop_back()
	if velocity != Vector2.ZERO:
		get_node("Vision").rotation = velocity.angle()
	move_and_slide()

func _on_touch(body: Node2D) -> void:
	if body.is_in_group("player") and freeze_time <= 0:
		Game.lives -= 1
		freeze_time = 2.0
		body.modulate = Color.RED
		create_tween().tween_property(body, "modulate", Color.WHITE, 0.3)
		if Game.lives <= 0:
			Game.lives = 3
			Game.score = 0
			Game.time_left = 180.0
			get_tree().call_deferred("reload_current_scene")
