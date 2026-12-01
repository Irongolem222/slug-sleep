extends Control

@export var frames: Array[Texture2D] = []
@export var seconds_per_frame: float = 0.15
@onready var texture_rect: TextureRect = $TextureRect

func _ready() -> void:
	for frame in frames:
		texture_rect.texture = frame
		await get_tree().create_timer(seconds_per_frame).timeout
	
	get_tree().change_scene_to_file.call_deferred("res://scenes/title_screen.tscn")

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		get_tree().change_scene_to_file("res://scenes/title_screen.tscn")
