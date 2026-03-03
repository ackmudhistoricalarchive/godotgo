extends Control

@onready var saves_container: VBoxContainer = $MarginContainer/VBoxContainer/SavesPanel/MarginContainer/SavesContainer

func _ready() -> void:
	_refresh_saves_list()

func _refresh_saves_list() -> void:
	for child in saves_container.get_children():
		child.queue_free()

	DirAccess.make_dir_recursive_absolute("user://saves")
	var dir := DirAccess.open("user://saves")
	if dir == null:
		var error_label := Label.new()
		error_label.text = "Could not access save directory."
		saves_container.add_child(error_label)
		return

	dir.list_dir_begin()
	var save_files: Array[String] = []
	while true:
		var file_name := dir.get_next()
		if file_name == "":
			break
		if dir.current_is_dir():
			continue
		if file_name.ends_with(".save"):
			save_files.append(file_name)
	dir.list_dir_end()
	save_files.sort()

	if save_files.is_empty():
		var empty_label := Label.new()
		empty_label.text = "No saved games found."
		saves_container.add_child(empty_label)
		return

	for save_file in save_files:
		var row := HBoxContainer.new()
		var save_label := Label.new()
		save_label.text = save_file
		save_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL

		var load_button := Button.new()
		load_button.text = "Load"
		load_button.pressed.connect(_on_load_selected.bind(save_file))

		row.add_child(save_label)
		row.add_child(load_button)
		saves_container.add_child(row)

func _on_load_selected(save_file: String) -> void:
	print("Selected save: ", save_file)
	get_tree().change_scene_to_file("res://scenes/Game.tscn")

func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
