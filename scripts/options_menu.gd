extends Control

const SETTINGS_PATH := "user://settings.cfg"

@onready var master_volume_slider: HSlider = $MarginContainer/VBoxContainer/VolumeRow/MasterVolumeSlider
@onready var fullscreen_checkbox: CheckBox = $MarginContainer/VBoxContainer/FullscreenCheckBox
@onready var saved_label: Label = $MarginContainer/VBoxContainer/SavedLabel

func _ready() -> void:
	_load_settings()

func _load_settings() -> void:
	var config := ConfigFile.new()
	var result := config.load(SETTINGS_PATH)

	if result == OK:
		master_volume_slider.value = config.get_value("audio", "master_volume_db", 0.0)
		fullscreen_checkbox.button_pressed = config.get_value("display", "fullscreen", false)
	else:
		master_volume_slider.value = 0.0
		fullscreen_checkbox.button_pressed = false

	_apply_master_volume(master_volume_slider.value)
	_apply_fullscreen(fullscreen_checkbox.button_pressed)

func _on_master_volume_slider_value_changed(value: float) -> void:
	_apply_master_volume(value)

func _on_fullscreen_check_box_toggled(button_pressed: bool) -> void:
	_apply_fullscreen(button_pressed)

func _apply_master_volume(db: float) -> void:
	var bus := AudioServer.get_bus_index("Master")
	if bus >= 0:
		AudioServer.set_bus_volume_db(bus, db)

func _apply_fullscreen(enabled: bool) -> void:
	if enabled:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)

func _on_save_button_pressed() -> void:
	var config := ConfigFile.new()
	config.set_value("audio", "master_volume_db", master_volume_slider.value)
	config.set_value("display", "fullscreen", fullscreen_checkbox.button_pressed)
	var result := config.save(SETTINGS_PATH)
	saved_label.text = "Saved." if result == OK else "Save failed."

func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
