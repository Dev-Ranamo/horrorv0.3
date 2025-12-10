extends Control



func _process(delta: float) -> void:
	if Input.is_action_just_pressed("exit"):
		get_tree().paused = !get_tree().paused
		visible = get_tree().paused
		if get_tree().paused == true:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		if get_tree().paused == false:
			Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)


func resume():
	get_tree().paused = false
	visible = false
	
func settings():
	pass
	
func controls():
	pass
	
func quit():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/ui/main_menu.tscn")
