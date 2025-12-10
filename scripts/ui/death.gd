extends Control

@export var scene_name: String

func _ready() -> void:

	await get_tree().create_timer(3.0, false).timeout
	get_tree().change_scene_to_file("res://scenes/ui/death.tscn")
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	$main_menu_button.visible = true


func _button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/ui/main_menu.tscn")
