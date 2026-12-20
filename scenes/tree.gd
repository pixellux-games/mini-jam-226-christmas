extends StaticBody2D

@export var tree_points: int = 100
@export var hits_needed: int = 3
@export var gift_colors: Array[Color]

var hit_counter: int = 0
var is_decorated: bool = false

func _ready() -> void:
	var hit_zone = get_node("HitZone")
	hit_zone.area_entered.connect(_on_present_hit)
	get_node("HitLabel").text = str(hit_counter)+ "/" + str(hits_needed)

func _on_present_hit(area: Area2D) -> void:
	if is_decorated:
		return
	if not area.is_in_group("present"):
		return
	area.queue_free()
	hit_counter += 1
	get_node("HitLabel").text = str(hit_counter)+ "/" + str(hits_needed)
	if hit_counter >= hits_needed:
		is_decorated = true
		Game.score += tree_points
		get_node("Gifts").visible = true
		get_node("HitLabel").add_theme_color_override("font_color", Color("3DDC5A"))
		for gift in get_node("Gifts").get_children():
			var color = gift_colors.pick_random()
			gift.get_node("Box").modulate = color
