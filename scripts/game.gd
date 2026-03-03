extends Node3D

@onready var player_sprite: Sprite2D = $CanvasLayer/PlayerSprite
@onready var save_feedback_label: Label = $CanvasLayer/SaveFeedbackLabel

var _time_passed := 0.0

func _process(delta: float) -> void:
	_time_passed += delta
	player_sprite.position.x = 640.0 + sin(_time_passed * 1.5) * 280.0
	player_sprite.position.y = 500.0 + cos(_time_passed * 2.3) * 40.0

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")

func _on_save_button_pressed() -> void:
	DirAccess.make_dir_recursive_absolute("user://saves")
	var save_name := Time.get_datetime_string_from_system().replace(":", "-") + ".save"
	var path := "user://saves/%s" % save_name
	var save_data := {
		"created": Time.get_unix_time_from_system(),
		"scene": "Game",
		"sprite_x": player_sprite.position.x,
	}
	var file := FileAccess.open(path, FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(save_data, "\t"))
		save_feedback_label.text = "Saved: %s" % save_name
	else:
		save_feedback_label.text = "Failed to save game"
