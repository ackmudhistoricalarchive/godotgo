extends Control

func _ready() -> void:
	$CenterContainer/VBoxContainer/NewGameButton.grab_focus()

func _on_new_game_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Game.tscn")

func _on_load_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/LoadMenu.tscn")

func _on_options_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/OptionsMenu.tscn")
