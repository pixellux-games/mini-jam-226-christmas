extends Area2D

@export var present_speed: float = 120.0
@export var present_colors: Array[Color]
@export var present_lifetime: float = 1.0

var present_direction: Vector2
var present_flight_time: float = 0.0

func _ready() -> void:
	var present_box = get_node("Box")
	present_box.modulate = present_colors.pick_random()
	body_entered.connect(_hit)

func _physics_process(delta: float) -> void:
	position += present_direction * present_speed * delta
	present_flight_time += delta
	if present_flight_time >= present_lifetime:
		queue_free()

func _hit(body: Node2D) -> void:
	if not body.is_in_group("player"):
		queue_free()
