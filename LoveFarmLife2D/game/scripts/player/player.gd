extends CharacterBody2D

@export var move_speed: float = 180.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var hoe_sprite: AnimatedSprite2D = $HoeAnimatedSprite2D
@onready var tool_holder: Node2D = $ToolHolder

var last_direction: String = "down"
var is_holding_hoe: bool = false


func _ready() -> void:
	update_character_visibility()

	for direction: String in ["down", "up", "left", "right"]:
		var animation_name: String = "idle_" + direction

		if hoe_sprite.sprite_frames.has_animation(animation_name):
			hoe_sprite.sprite_frames.set_animation_speed(
				animation_name,
				2.0
			)


func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.pressed and not event.echo and event.keycode == KEY_H:
			toggle_hoe()


func _physics_process(_delta: float) -> void:
	var direction: Vector2 = Input.get_vector(
		"ui_left",
		"ui_right",
		"ui_up",
		"ui_down"
	)

	velocity = direction * move_speed
	move_and_slide()

	update_direction(direction)
	update_animation()


func update_direction(direction: Vector2) -> void:
	if direction.length() <= 0.0:
		return

	if abs(direction.x) > abs(direction.y):
		last_direction = "left" if direction.x < 0.0 else "right"
	else:
		last_direction = "up" if direction.y < 0.0 else "down"


func update_animation() -> void:
	var animation_name: String

	if velocity.length() > 0.0:
		animation_name = "walk_" + last_direction
	else:
		animation_name = "idle_" + last_direction

	if is_holding_hoe:
		play_hoe_animation(animation_name)
	else:
		play_normal_animation(animation_name)


func play_normal_animation(animation_name: String) -> void:
	if not animated_sprite.sprite_frames.has_animation(animation_name):
		return

	if velocity.length() > 0.0:
		if animated_sprite.animation != animation_name or not animated_sprite.is_playing():
			animated_sprite.play(animation_name)
	else:
		if animated_sprite.animation != animation_name:
			animated_sprite.play(animation_name)
			animated_sprite.stop()
			animated_sprite.frame = 0
		elif animated_sprite.is_playing() or animated_sprite.frame != 0:
			animated_sprite.stop()
			animated_sprite.frame = 0


func play_hoe_animation(animation_name: String) -> void:
	if not hoe_sprite.sprite_frames.has_animation(animation_name):
		return

	if hoe_sprite.animation != animation_name or not hoe_sprite.is_playing():
		hoe_sprite.play(animation_name)


func toggle_hoe() -> void:
	is_holding_hoe = not is_holding_hoe

	update_character_visibility()
	update_animation()


func update_character_visibility() -> void:
	animated_sprite.visible = not is_holding_hoe
	hoe_sprite.visible = is_holding_hoe
	tool_holder.visible = false
