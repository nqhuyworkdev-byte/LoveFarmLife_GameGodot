extends StaticBody2D

@onready var interaction_area: Area2D = $InteractionArea
@onready var prompt_label: Label = $CanvasLayer/InteractionPrompt

var player_nearby: bool = false


func _ready() -> void:
	prompt_label.text = "Nhấn E để vào nhà"
	prompt_label.visible = false


func _process(_delta: float) -> void:
	player_nearby = false

	var bodies := interaction_area.get_overlapping_bodies()

	for body in bodies:
		if body is CharacterBody2D:
			player_nearby = true
			break

	prompt_label.visible = player_nearby

	if Input.is_key_pressed(KEY_E):
		print("Player nearby: ", player_nearby)
		print("Overlapping bodies: ", bodies)


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.pressed and not event.echo and event.keycode == KEY_E:
			if player_nearby:
				enter_house()


func enter_house() -> void:
	get_tree().change_scene_to_file(
		"res://scenes/world/house_interior.tscn"
	)
