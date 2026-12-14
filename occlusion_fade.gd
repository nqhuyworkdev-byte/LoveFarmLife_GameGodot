extends StaticBody2D

@export_range(0.1, 1.0) var faded_alpha: float = 0.45
@export var fade_duration: float = 0.2

@onready var sprite: Sprite2D = $Sprite2D
@onready var detection_area: Area2D = $Area2D

var is_faded: bool = false
var fade_tween: Tween


func _process(_delta: float) -> void:
	var should_fade := false

	for body in detection_area.get_overlapping_bodies():
		if body is CharacterBody2D:
			# Player ở phía sau gốc cây theo trục Y.
			if body.global_position.y < global_position.y:
				should_fade = true
				break

	if should_fade != is_faded:
		is_faded = should_fade
		update_fade()


func update_fade() -> void:
	if fade_tween and fade_tween.is_running():
		fade_tween.kill()

	var target_alpha := faded_alpha if is_faded else 1.0

	fade_tween = create_tween()
	fade_tween.tween_property(
		sprite,
		"modulate:a",
		target_alpha,
		fade_duration
	)
